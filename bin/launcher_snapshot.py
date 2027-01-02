"""Launcher release snapshot planner; explicit --excavate applies and pushes CI updates."""
import argparse
import json
import os
import re
import subprocess
import time
import urllib.error
import urllib.request
from email.utils import parsedate_to_datetime
from pathlib import Path

API = 'https://api.github.com/repos/bmorcelli/Launcher/releases/latest'
BASE = 'https://github.com/bmorcelli/Launcher/releases/download/'
VERSION = re.compile(r'\d+\.\d+\.\d+')
DIGEST = re.compile(r'sha256:[a-f0-9]{64}')


def version(value):
  if not isinstance(value, str) or not VERSION.fullmatch(value):
    raise ValueError('Invalid version')
  return tuple(map(int, value.split('.')))


def retry_delay(error, attempt, now):
  # Retry temporary service failures and throttling, not ordinary authorization failures.
  headers = error.headers
  retry = headers.get('Retry-After')
  remaining = headers.get('X-RateLimit-Remaining')
  if error.code not in (429, 502, 503, 504) and not (error.code == 403 and (retry or remaining == '0')):
    return None
  try:
    if retry:
      delay = int(retry) if retry.isdecimal() else parsedate_to_datetime(retry).timestamp() - now
    elif remaining == '0' and headers.get('X-RateLimit-Reset'):
      delay = int(headers['X-RateLimit-Reset']) - now
    else:
      delay = (2 if error.code in (502, 503, 504) else 60) * (2 ** attempt)
  except (ValueError, TypeError, OverflowError):
    return None
  return max(1, delay)


def fetch(*, sleep=time.sleep, clock=time.time, opener=None):
  headers = {'Accept': 'application/vnd.github+json', 'User-Agent': 'gesu-release-planner'}
  token = os.environ.get('SCOOP_GH_TOKEN') or os.environ.get('GH_TOKEN') or os.environ.get('GITHUB_TOKEN')
  if not token or not token.strip():
    raise ValueError('GitHub API authentication is required.')
  headers['Authorization'] = 'Bearer ' + token
  # Do not forward credentials through redirects.
  class NoRedirect(urllib.request.HTTPRedirectHandler):
    def redirect_request(self, *args, **kwargs):
      return None
  opener = opener or urllib.request.build_opener(NoRedirect())
  budget = 120
  for attempt in range(3):
    try:
      with opener.open(urllib.request.Request(API, headers=headers), timeout=30) as response:
        return json.load(response)
    except urllib.error.HTTPError as error:
      delay = retry_delay(error, attempt, clock())
      if attempt == 2 or delay is None or delay > budget:
        raise
      error.close()
      print(f'EXCAVATOR_HTTP_RETRY api.github.com {error.code} {attempt + 2}/3 {delay:g}s', flush=True)
      sleep(delay)
      budget -= delay


def plan(bucket, release, apps=None):
  tag = release['tag_name']
  version(tag)
  if release.get('draft') is not False or release.get('prerelease') is not False:
    raise ValueError('Not a stable published release')
  assets = release['assets']
  if not isinstance(assets, list):
    raise ValueError('Invalid asset list')
  result = []
  for path in select(bucket, apps):
    row = {'app': path.stem}
    try:
      manifest = json.loads(path.read_text(encoding='utf-8-sig'))
      current = manifest['version']
      version(current)
      url = manifest['url']
      prefix = BASE + current + '/'
      if not isinstance(url, str) or not url.startswith(prefix):
        raise ValueError('Unexpected current URL')
      name = url[len(prefix):]
      if not re.fullmatch(r'Launcher-[A-Za-z0-9_.-]+\.bin', name):
        raise ValueError('Unexpected asset name')
      expected = BASE + tag + '/' + name
      if manifest['checkver']['github'] != API or manifest['autoupdate']['url'] != BASE + '$version/' + name:
        raise ValueError('Unexpected manifest update configuration')
      if manifest['autoupdate']['hash']['url'] != 'https://api.github.com/repos/bmorcelli/Launcher/releases/tags/$version':
        raise ValueError('Unexpected hash source')
      if version(tag) < version(current):
        raise ValueError('Downgrade refused')
      matches = [a for a in assets if a.get('name') == name]
      if len(matches) != 1:
        raise ValueError('Missing or duplicate asset')
      asset = matches[0]
      digest = asset.get('digest')
      if asset.get('browser_download_url') != expected or not isinstance(digest, str) or not DIGEST.fullmatch(digest):
        raise ValueError('Invalid asset URL or SHA-256 digest')
      old_hash = manifest['hash']
      if not isinstance(old_hash, str) or not re.fullmatch(r'[a-fA-F0-9]{64}', old_hash):
        raise ValueError('Invalid manifest hash')
      row.update(status='current' if (current, old_hash.lower()) == (tag, digest[7:]) else 'update', version=tag, url=expected, hash=digest[7:])
    except (ValueError, KeyError, TypeError, AttributeError) as exc:
      row.update(status='error', reason=str(exc))
    result.append(row)
  return result


def select(bucket, apps=None):
  paths = sorted(bucket.glob('Launcher-*.json'))
  return [p for p in paths if p.name != 'Launcher-All.json' and (apps is None or p.stem in apps)]


def build_plan(bucket, apps=None):
  paths = select(bucket, apps)
  if not paths:
    return []
  try:
    return plan(bucket, fetch(), apps)
  except (OSError, ValueError, KeyError, TypeError, AttributeError) as exc:
    return [{'app': p.stem, 'status': 'error', 'reason': str(exc)} for p in paths]


def git(root, *args, stdin_text=None):
  return subprocess.run(['git', *args], cwd=root, input=stdin_text, text=True, capture_output=True, check=True).stdout


def rewrite(path, row):
  original = path.read_bytes()
  text = original.decode('utf-8-sig')
  expected = json.loads(text)
  for key in ('version', 'url', 'hash'):
    pattern = r'(?m)^    "' + key + r'": "[^"\r\n]*"(?=,?\r?$)'
    text, count = re.subn(pattern, lambda _, key=key: '    "' + key + '": ' + json.dumps(row[key]), text)
    if count != 1:
      raise ValueError(f'Unexpected formatting: {path.name}: {key}')
    expected[key] = row[key]
  if json.loads(text) != expected:
    raise ValueError(f'Unexpected manifest changes: {path.name}')
  return (b'\xef\xbb\xbf' if original.startswith(b'\xef\xbb\xbf') else b'') + text.encode('utf-8')


def hide(root, paths):
  enabled = subprocess.run(['git', 'config', '--bool', 'core.sparseCheckout'], cwd=root, text=True, capture_output=True, check=False).stdout.strip() == 'true'
  patterns = git(root, 'sparse-checkout', 'list').splitlines() if enabled else ['/*', '/bucket/**']
  patterns += ['!/bucket/' + p.name for p in paths]
  git(root, 'sparse-checkout', 'set', '--no-cone', '--stdin', stdin_text='\n'.join(patterns) + '\n')
  if any(p.exists() for p in paths) or git(root, 'status', '--porcelain', '-uno'):
    raise RuntimeError('Launcher sparse checkout did not leave a clean worktree')


def excavate(bucket, rows):
  root = bucket.parent.resolve()
  if git(root, 'status', '--porcelain', '-uno'):
    raise RuntimeError('Launcher updater requires a clean tracked worktree')
  paths = [bucket / (r['app'] + '.json') for r in rows]
  if any(not re.fullmatch(r'Launcher-[A-Za-z0-9_.-]+', r['app']) for r in rows):
    raise ValueError('Unsafe Launcher manifest name')
  changes = []
  for row, path in zip(rows, paths):
    if row['status'] == 'error':
      with open(os.environ['CHECKVER_FAILURES'], 'a', encoding='utf-8') as report:
        report.write(f"{row['app']}: {row['reason']}\n")
    elif row['status'] == 'update':
      changes.append((path, rewrite(path, row)))
  if changes:
    names = [p.stem for p, _ in changes]
    relative = ['bucket/' + p.name for p, _ in changes] + ['SHA256SUMS', 'SHA256SUMS.previous']
    originals = [(root / rel, (root / rel).read_bytes()) for rel in relative]
    committed = False
    try:
      for path, data in changes:
        path.write_bytes(data)
      args = ','.join("'" + name + "'" for name in names)
      subprocess.run(['pwsh', '-NoProfile', '-NonInteractive', '-Command', "$ErrorActionPreference = 'Stop'; & './bin/Test-Hashes.ps1' -App @(" + args + ') -UpdateSums'], cwd=root, check=True)
      git(root, 'config', 'user.name', 'github-actions[bot]')
      git(root, 'config', 'user.email', '41898282+github-actions[bot]@users.noreply.github.com')
      git(root, 'add', '--', *relative)
      git(root, 'commit', '-m', '(chore): Update Launcher snapshot manifests and checksums')
      committed = True
      # Do not rebase or force a conflicting metadata update.
      git(root, 'push', 'origin', 'HEAD:' + os.environ['GITHUB_REF_NAME'])
    except BaseException:
      if not committed:
        for path, data in originals:
          path.write_bytes(data)
        git(root, 'reset', '--', *relative)
      raise
  if paths:
    hide(root, paths)


def main():
  parser = argparse.ArgumentParser(description=__doc__)
  parser.add_argument('bucket', type=Path)
  parser.add_argument('--apps', nargs='+')
  parser.add_argument('--excavate', action='store_true')
  args = parser.parse_args()
  if not args.bucket.is_dir():
    parser.error('Bucket directory does not exist')
  rows = build_plan(args.bucket.resolve(), args.apps)
  if args.excavate:
    excavate(args.bucket.resolve(), rows)
  print(json.dumps(rows, indent=2))
  return 0 if args.excavate else int(any(row['status'] == 'error' for row in rows))


if __name__ == '__main__':
  raise SystemExit(main())
