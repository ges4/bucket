#!/usr/bin/env python3
"""Preview or submit public, manifest-verified downloads with no VT report."""

import argparse
import hashlib
import importlib.util
import json
import os
import re
import secrets
import sys
import tempfile
import time
from collections import Counter
from pathlib import Path
from urllib.error import HTTPError
from urllib.parse import unquote, urlsplit, urlunsplit
from urllib.request import HTTPRedirectHandler, Request, build_opener

from custom_downloads import custom_download, download_nodes

SPEC = importlib.util.spec_from_file_location('vt_lookup', Path(__file__).with_name('check-virustotal.py'))
vt = importlib.util.module_from_spec(SPEC)
SPEC.loader.exec_module(vt)
ROOT = Path(__file__).resolve().parents[1]
MAX_SIZE = 650_000_000
LARGE_SIZE = 32_000_000
FILE_API = vt.API.rstrip('/')
HASH = re.compile(r'[0-9a-f]{64}')
APP = re.compile(r'[A-Za-z0-9][A-Za-z0-9._+-]*')


def https_url(url):
  if not isinstance(url, str) or any(ord(c) < 33 for c in url):
    raise ValueError('Invalid download URL')
  parts = urlsplit(url)
  if parts.scheme != 'https' or not parts.hostname or parts.username or parts.password:
    raise ValueError('Only public HTTPS URLs without embedded credentials are supported')
  return parts


def select(root, app, selected_hash=None, max_files=1):
  if not APP.fullmatch(app) or not 1 <= max_files <= 5:
    raise ValueError('Select one exact manifest and a limit of 1-5 files')
  if selected_hash is not None and not HASH.fullmatch(selected_hash):
    raise ValueError('Invalid SHA-256 selector')
  files = [p for p in (root / 'bucket').glob('*.json') if p.stem.casefold() == app.casefold()]
  if len(files) != 1:
    raise ValueError('Manifest missing or ambiguous')
  path = files[0]
  manifest = json.loads(path.read_text(encoding='utf-8-sig'))
  version = manifest['version']
  if not isinstance(version, str) or not version or not re.fullmatch(r'[A-Za-z0-9._+~-]+', version):
    raise ValueError('Invalid manifest version')
  indexed = vt.select_hashes(root / 'SHA256SUMS', [path.stem])
  expected = Counter()
  groups = {}
  custom = custom_download(manifest)
  for arch, node in download_nodes(manifest):
    if 'url' not in node:
      continue
    if arch not in ('', '32bit', '64bit', 'arm64'):
      raise ValueError('Unsupported architecture')
    urls, hashes = node['url'], node.get('hash')
    urls = urls if isinstance(urls, list) else [urls]
    hashes = hashes if isinstance(hashes, list) else [hashes]
    if not urls or len(urls) != len(hashes):
      raise ValueError('Missing or ambiguous manifest hashes')
    for url, digest in zip(urls, hashes):
      if not isinstance(digest, str):
        raise ValueError('Missing manifest SHA-256')
      digest = digest.lower().removeprefix('sha256:')
      if not HASH.fullmatch(digest):
        raise ValueError('Only manifest SHA-256 is supported for submission')
      parsed = https_url(url)
      name = unquote(parsed.path.rsplit('/', 1)[-1]) or (
        parsed.fragment[1:] if parsed.fragment.startswith('/') else 'download')
      if not name or not re.fullmatch(r'[A-Za-z0-9][A-Za-z0-9 ._()+@-]*', name):
        raise ValueError('Unsupported or ambiguous download filename')
      indexed_name = f'{path.stem}@{version}/' + (f'{arch}/' if arch else '') + name
      expected[digest, indexed_name] += 1
      clean_url = urlunsplit(parsed._replace(fragment=''))
      row = groups.setdefault(digest, {'sha256': digest, 'files': [], 'filename': name,
                                      'download': clean_url, 'url': vt.GUI + digest})
      if custom:
        row['lookup_only'] = True
      row['files'].append(indexed_name)
  actual = Counter((digest, name) for digest, names in indexed.items() for name in names)
  if not expected or actual != expected:
    raise ValueError('Manifest and SHA256SUMS differ; repair the index first')
  if selected_hash:
    groups = {k: v for k, v in groups.items() if k == selected_hash}
  if not groups or len(groups) > max_files:
    raise ValueError('Selection empty or exceeds max_files; narrow by SHA-256 or raise the limit')
  return list(groups.values())


class HttpsRedirect(HTTPRedirectHandler):
  def redirect_request(self, req, fp, code, msg, headers, newurl):
    https_url(newurl)
    return super().redirect_request(req, fp, code, msg, headers, newurl)


def download(row, destination, opener=None):
  if row.get('lookup_only'):
    raise ValueError('Custom payload is lookup-only; public submission is disabled')
  # Separate opener and request: never attach an API key to the source host.
  opener = opener or build_opener(HttpsRedirect())
  request = Request(row['download'], headers={'User-Agent': 'Scoop/1.0 (+https://scoop.sh/)',
                                             'Accept-Encoding': 'identity'})
  digest = hashlib.sha256()
  size = 0
  with opener.open(request, timeout=60) as response, destination.open('xb') as stream:
    length = response.headers.get('Content-Length')
    if length is not None and not 0 < int(length) <= MAX_SIZE:
      raise ValueError('Download exceeds size limit or is empty')
    while chunk := response.read(1024 * 1024):
      size += len(chunk)
      if size > MAX_SIZE:
        raise ValueError('Download exceeds 650 MB limit')
      digest.update(chunk)
      stream.write(chunk)
  if not size or digest.hexdigest() != row['sha256']:
    raise ValueError('Download SHA-256 mismatch or empty file')
  return size


def upload_url(value):
  # Never forward credentials to an arbitrary host or plain HTTP.
  parts = https_url(value)
  if parts.hostname != 'www.virustotal.com' or parts.port not in (None, 443) or parts.fragment:
    raise ValueError('Unexpected VirusTotal upload host')
  return value


class Session:
  def __init__(self, opener, key, user_id=None, sleep=time.sleep):
    self.opener, self.key, self.sleep = opener, key, sleep
    self.budget = vt.QuotaBudget()
    self.calls = 0
    self.budget.update(opener, key, user_id)
    if not self.budget.remaining:
      raise ValueError(self.budget.error or 'Shared quota reserve reached')

  def charge(self):
    if not self.budget.remaining:
      raise ValueError('Shared quota reserve reached')
    self.sleep(16)  # Includes spacing after the initial quota query.
    self.budget.remaining -= 1
    self.calls += 1

  def lookup(self, digest):
    self.charge()
    report, _ = vt.lookup(self.opener, self.key, digest)
    return report

  def json_request(self, url, *, data=None, headers=None, timeout=60):
    self.charge()
    request = Request(upload_url(url), data=data,
                      headers={'x-apikey': self.key, 'Accept': 'application/json', **(headers or {})})
    with self.opener.open(request, timeout=timeout) as response:
      return json.load(response)


def multipart(path, name, boundary):
  head = (f'--{boundary}\r\nContent-Disposition: form-data; name="file"; filename="{name}"\r\n'
          'Content-Type: application/octet-stream\r\n\r\n').encode('ascii')
  tail = f'\r\n--{boundary}--\r\n'.encode('ascii')

  def chunks():
    yield head
    with path.open('rb') as stream:
      while chunk := stream.read(1024 * 1024):
        yield chunk
    yield tail

  return chunks(), len(head) + path.stat().st_size + len(tail)


def submit(session, row, path, size, before_post):
  needed = 2 if size >= LARGE_SIZE else 1
  if session.budget.remaining < needed:
    raise ValueError('Insufficient quota for complete upload')
  url = FILE_API
  if size >= LARGE_SIZE:
    url = upload_url(session.json_request(FILE_API + '/upload_url')['data'])
  boundary = 'vtadd-' + secrets.token_hex(24)
  body, length = multipart(path, row['filename'], boundary)
  # Persist uncertain state before making the non-idempotent request.
  before_post()
  response = session.json_request(url, data=body, timeout=600, headers={
    'Content-Type': 'multipart/form-data; boundary=' + boundary, 'Content-Length': str(length)})
  item = response['data']
  if item.get('type') != 'analysis' or not isinstance(item.get('id'), str) or not item['id']:
    raise ValueError('Upload response did not contain an analysis ID')
  if not re.fullmatch(r'[A-Za-z0-9_+=:/.-]{1,512}', item['id']):
    raise ValueError('Unexpected analysis ID')
  return item['id']


def run(rows, session, output, *, fetch=download):
  if session is not None and any(row.get('lookup_only') for row in rows):
    raise ValueError('Custom payload is lookup-only; use vt-get')
  def save():
    temporary = output.with_suffix('.tmp')
    temporary.write_text(json.dumps({'results': rows}, indent=2) + '\n', encoding='utf-8')
    temporary.replace(output)

  # Do not publish upstream query strings (which can contain download tokens).
  public = [{k: v for k, v in row.items() if k != 'download'} for row in rows]
  original = rows
  rows = public
  for row in rows:
    row['status'] = 'PREVIEW' if session is None else 'NOT_CHECKED'
  save()
  if session is None:
    return rows
  for source, row in zip(original, rows):
    try:
      report = session.lookup(row['sha256'])
      if report['status'] == 'NO_REPORT':
        with tempfile.TemporaryDirectory(prefix='vt-add-') as directory:
          path = Path(directory) / 'sample'
          size = fetch(source, path)
          row['size'] = size

          def before_post(current=row):
            current['status'] = 'SUBMISSION_UNCERTAIN'
            save()

          row['analysis_id'] = submit(session, row, path, size, before_post)
          row['status'] = 'SUBMITTED'
      elif report['status'] in ('DETECTED', 'NO_DETECTIONS', 'INCOMPLETE'):
        row.update(status='EXISTING_REPORT', lookup_status=report['status'])
      else:
        raise ValueError('Report lookup failed; no upload attempted')
    except HTTPError as exc:
      if row['status'] != 'SUBMISSION_UNCERTAIN':
        row['status'] = 'ERROR'
      row['note'] = f'HTTP {exc.code}'
      save()
      break
    except Exception:
      # Raw exceptions may contain credentials, URLs or response bodies.
      if row['status'] != 'SUBMISSION_UNCERTAIN':
        row['status'] = 'ERROR'
      row['note'] = 'Request, verification or response failed; review before retrying'
      save()
      break
    save()
  return rows


def main():
  parser = argparse.ArgumentParser(description=__doc__)
  parser.add_argument('--app', required=True)
  parser.add_argument('--sha256', type=str.lower)
  parser.add_argument('--max-files', type=int, default=1)
  parser.add_argument('--submit', action='store_true', help='Authorise PUBLIC VirusTotal submission')
  parser.add_argument('--output', type=Path, default=Path('vt-add-results.json'))
  args = parser.parse_args()
  try:
    rows = select(ROOT, args.app, args.sha256, args.max_files)
    session = None
    if args.submit:
      if any(row.get('lookup_only') for row in rows):
        print('This custom payload is lookup-only; use vt-get. No submission attempted.', file=sys.stderr)
        return 2
      key = os.environ.get('VIRUSTOTAL_API_KEY', '').strip()
      if not key:
        raise ValueError('Missing VIRUSTOTAL_API_KEY')
      session = Session(build_opener(vt.NoRedirect()), key,
                        os.environ.get('VIRUSTOTAL_USER_ID', '').strip() or None)
    results = run(rows, session, args.output)
  except (OSError, ValueError, KeyError, TypeError, AttributeError):
    print('Selection or quota setup failed; check the manifest, index, input limits and API quota.', file=sys.stderr)
    return 2
  summary = ['## VirusTotal submission', '',
             'Public submission enabled.' if args.submit else 'Offline preview; no API requests or uploads.', '']
  summary += [f"- {row['status']}: {row['sha256']} | {row['url']}" +
              (f" | analysis ID: {row['analysis_id']}" if 'analysis_id' in row else '') for row in results]
  summary += ['', 'SUBMITTED is not a verdict. Run vt-get with refresh=true after analysis finishes.']
  text = '\n'.join(summary) + '\n'
  print(text)
  if os.environ.get('GITHUB_STEP_SUMMARY'):
    with open(os.environ['GITHUB_STEP_SUMMARY'], 'a', encoding='utf-8') as stream:
      stream.write(text)
  return 0 if all(row['status'] in ('PREVIEW', 'SUBMITTED', 'EXISTING_REPORT') for row in results) else 1


if __name__ == '__main__':
  sys.exit(main())
