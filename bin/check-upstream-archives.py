#!/usr/bin/env python3
"""Check GitHub repository archive flags without changing manifests or update tiers."""

import argparse
import fnmatch
import html
import json
import os
import re
from collections import defaultdict
from datetime import datetime, timezone
from pathlib import Path
from urllib.error import HTTPError, URLError
from urllib.parse import urlsplit
from urllib.request import HTTPRedirectHandler, Request, build_opener

ROOT = Path(__file__).resolve().parents[1]
SELF = 'ges4/bucket'
REPO = re.compile(r'[a-z0-9][a-z0-9-]*/[a-z0-9_.-]+', re.IGNORECASE)
RESERVED = {'about', 'account', 'apps', 'collections', 'contact', 'customer-stories',
            'enterprise', 'events', 'explore', 'features', 'issues', 'login', 'marketplace',
            'new', 'notifications', 'orgs', 'organizations', 'pricing', 'pulls', 'search',
            'settings', 'site', 'sponsors', 'topics', 'trending', 'users'}


def repository(url):
  if not isinstance(url, str):
    return None
  try:
    parts = urlsplit(url)
  except ValueError:
    return None
  if parts.scheme not in ('http', 'https') or parts.username or parts.password:
    return None
  path = parts.path.strip('/').split('/')
  if parts.hostname == 'api.github.com':
    if path[:1] != ['repos']:
      return None
    path = path[1:]
  elif parts.hostname == 'github.com':
    if path[0].lower() in RESERVED:
      return None
  elif parts.hostname not in ('raw.githubusercontent.com', 'codeload.github.com'):
    return None
  if len(path) < 2:
    return None
  name = '/'.join(path[:2]).removesuffix('.git').lower()
  if not REPO.fullmatch(name) or name.split('/')[1] in ('.', '..'):
    return None
  return name


def strings(value):
  if isinstance(value, str):
    yield value
  elif isinstance(value, list):
    for item in value:
      yield from strings(item)


def sources(manifest):
  """Use explicit upstream references first; downloads are only a fallback."""
  refs = defaultdict(set)
  checkver = manifest.get('checkver')
  fields = [('homepage', manifest.get('homepage'))]
  if isinstance(checkver, dict):
    fields.extend((f'checkver.{key}', checkver.get(key)) for key in ('github', 'url'))
  elif isinstance(checkver, str):
    fields.append(('checkver', checkver))
  for field, url in fields:
    if (name := repository(url)) and name != SELF:
      refs[name].add(field)
  if refs:
    return refs
  downloads = [('url', manifest.get('url'))]
  for arch, data in manifest.get('architecture', {}).items():
    downloads.append((f'architecture.{arch}.url', data.get('url')))
  for field, urls in downloads:
    for url in strings(urls):
      if (name := repository(url)) and name != SELF:
        refs[name].add(field)
  return refs


class ApiRedirect(HTTPRedirectHandler):
  def redirect_request(self, req, fp, code, msg, headers, newurl):
    target = urlsplit(newurl)
    if target.scheme != 'https' or target.netloc != 'api.github.com':
      raise HTTPError(req.full_url, code, 'Unsafe API redirect', headers, fp)
    return super().redirect_request(req, fp, code, msg, headers, newurl)


def lookup(name, token, opener):
  headers = {'Accept': 'application/vnd.github+json', 'User-Agent': 'ges4-bucket-upstream-archive'}
  if not token or not token.strip():
    return 'unknown', 'GitHub API authentication is required', True
  headers['Authorization'] = f'Bearer {token}'
  req = Request(f'https://api.github.com/repos/{name}', headers=headers)
  try:
    with opener.open(req, timeout=15) as response:
      data = json.load(response)
    archived = data.get('archived') if isinstance(data, dict) else None
    if type(archived) is not bool:
      return 'unknown', 'Missing or invalid archived flag', False
    return ('archived' if archived else 'not_archived'), '', False
  except HTTPError as exc:
    # Missing/private/deleted repositories and rate limits are not archive evidence.
    stop = exc.code in (401, 429) or (exc.code == 403 and (
      exc.headers.get('X-RateLimit-Remaining') == '0' or exc.headers.get('Retry-After') is not None))
    return 'unknown', f'HTTP {exc.code}', stop
  except (URLError, OSError, ValueError):
    return 'unknown', 'Network or invalid response', False


def scan(root, app, query):
  acknowledged = json.loads((root / 'bin/upstream-archive-acknowledged.json').read_text(encoding='utf-8'))
  if not isinstance(acknowledged, dict) or any(
    not isinstance(names, list) or any(not isinstance(n, str) or not REPO.fullmatch(n) for n in names)
    for names in acknowledged.values()
  ):
    raise ValueError('Invalid archive acknowledgement configuration')
  known = {app.lower(): {n.lower() for n in names} for app, names in acknowledged.items()}
  manifests = [p for p in sorted((root / 'bucket').glob('*.json'))
               if fnmatch.fnmatchcase(p.stem.lower(), app.lower())]
  if not manifests:
    raise ValueError(f'No manifests match {app!r}')
  refs = defaultdict(dict)
  skipped = []
  for path in manifests:
    manifest = json.loads(path.read_text(encoding='utf-8-sig'))
    repos = sources(manifest)
    if not repos:
      skipped.append(path.stem)
    for name, fields in repos.items():
      refs[name][path.stem] = sorted(fields)
  results = []
  stopped = False
  for name, apps in sorted(refs.items()):
    if stopped:
      status, detail = 'unknown', 'Not queried after API authentication or rate-limit failure'
    else:
      status, detail, stopped = query(name)
    results.append({'repository': name, 'status': status, 'detail': detail,
                    'packages': [{'name': app, 'sources': fields,
                                  'acknowledged': name in known.get(app.lower(), set())}
                                 for app, fields in sorted(apps.items())]})
  return {'checked_at': datetime.now(timezone.utc).isoformat(),
          'selected_manifests': len(manifests), 'without_github_source': skipped, 'repositories': results}


def cell(value):
  return html.escape(str(value)).replace('|', '&#124;').replace('\n', ' ').replace('\r', ' ')


def summarize(report):
  rows = report['repositories']
  counts = {status: sum(r['status'] == status for r in rows) for status in ('not_archived', 'archived', 'unknown')}
  review = sum(r['status'] == 'archived' and any(not p['acknowledged'] for p in r['packages']) for r in rows)
  stale = sum(r['status'] == 'not_archived' and any(p['acknowledged'] for p in r['packages']) for r in rows)
  lines = ['## Upstream archive check', '',
           f"- Checked at: {report['checked_at']}",
           f"- Manifests selected: {report['selected_manifests']}",
           f"- Without an identifiable external GitHub source: {len(report['without_github_source'])}",
           f"- Unique repositories: {len(rows)} (not archived: {counts['not_archived']}, archived: {counts['archived']}, unknown: {counts['unknown']})",
           f'- Archived repositories requiring review: {review}',
           f'- Non-archived repositories with stale archive acknowledgements: {stale}', '',
           '| Repository | Package | Source | Status | Detail |', '|---|---|---|---|---|']
  for row in rows:
    for pkg in row['packages']:
      status = row['status']
      if status == 'not_archived' and not pkg['acknowledged']:
        continue
      if status == 'archived':
        status += ' (acknowledged)' if pkg['acknowledged'] else ' (review)'
      elif status == 'not_archived':
        status += ' (remove stale acknowledgement)'
      name = row['repository']
      lines.append(f"| [{name}](https://github.com/{name}) | {cell(pkg['name'])} | "
                   f"{cell(', '.join(pkg['sources']))} | {status} | {cell(row['detail'])} |")
  lines.extend(['', 'The JSON report includes non-archived repositories and manifests without a GitHub source.',
                'Archive flags describe repositories, not whether a whole application is discontinued.'])
  return '\n'.join(lines) + '\n', bool(review or counts['unknown'] or stale)


def main():
  parser = argparse.ArgumentParser(description=__doc__)
  parser.add_argument('--app', default='*', help='Case-insensitive manifest name or wildcard')
  parser.add_argument('--output', type=Path, default=Path('upstream-archives.json'))
  args = parser.parse_args()
  token = os.environ.get('SCOOP_GH_TOKEN') or os.environ.get('GH_TOKEN') or os.environ.get('GITHUB_TOKEN')
  if not token or not token.strip():
    parser.error('GitHub API authentication is required.')
  opener = build_opener(ApiRedirect())
  report = scan(ROOT, args.app, lambda name: lookup(name, token, opener))
  args.output.write_text(json.dumps(report, indent=2) + '\n', encoding='utf-8')
  summary, failed = summarize(report)
  print(summary)
  if path := os.environ.get('GITHUB_STEP_SUMMARY'):
    with open(path, 'a', encoding='utf-8') as stream:
      stream.write(summary)
  return int(failed)


if __name__ == '__main__':
  raise SystemExit(main())
