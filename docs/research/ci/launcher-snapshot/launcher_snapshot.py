"""Read-only Launcher release planner. No manifest writes or firmware downloads."""
import argparse
import json
import os
import re
import urllib.request
from pathlib import Path

API = 'https://api.github.com/repos/bmorcelli/Launcher/releases/latest'
BASE = 'https://github.com/bmorcelli/Launcher/releases/download/'
VERSION = re.compile(r'\d+\.\d+\.\d+')
DIGEST = re.compile(r'sha256:[a-f0-9]{64}')


def version(value):
  if not isinstance(value, str) or not VERSION.fullmatch(value):
    raise ValueError('Invalid version')
  return tuple(map(int, value.split('.')))


def fetch():
  headers = {'Accept': 'application/vnd.github+json', 'User-Agent': 'gesu-release-planner'}
  token = os.environ.get('GITHUB_TOKEN')
  if token:
    headers['Authorization'] = 'Bearer ' + token
  # Do not forward credentials through redirects.
  class NoRedirect(urllib.request.HTTPRedirectHandler):
    def redirect_request(self, *args, **kwargs):
      return None
  with urllib.request.build_opener(NoRedirect()).open(urllib.request.Request(API, headers=headers), timeout=30) as response:
    return json.load(response)


def plan(bucket, release):
  tag = release['tag_name']
  version(tag)
  if release.get('draft') is not False or release.get('prerelease') is not False:
    raise ValueError('Not a stable published release')
  assets = release['assets']
  if not isinstance(assets, list):
    raise ValueError('Invalid asset list')
  result = []
  for path in sorted(bucket.glob('Launcher-*.json')):
    if path.name == 'Launcher-All.json':
      continue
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
      if manifest['checkver']['url'] != API or manifest['autoupdate']['url'] != BASE + '$version/' + name:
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


def main():
  parser = argparse.ArgumentParser(description=__doc__)
  parser.add_argument('bucket', type=Path)
  args = parser.parse_args()
  if not args.bucket.is_dir():
    parser.error('Bucket directory does not exist')
  rows = plan(args.bucket, fetch())
  print(json.dumps(rows, indent=2))
  return int(not rows or any(row['status'] == 'error' for row in rows))


if __name__ == '__main__':
  raise SystemExit(main())
