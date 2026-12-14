"""Manifest-declared, hash-pinned custom payloads; no network access."""
import re
from urllib.parse import urlsplit

RECORD = re.compile(
  r'gesu-download-v1\|curl-impersonate\|(firefox[0-9]+)\|'
  r'(https://[A-Za-z0-9.-]+/[A-Za-z0-9._~/-]+)\|([0-9a-f]{64})\|lookup-only')
PLACEHOLDER = re.compile(
  r'https://raw\.githubusercontent\.com/ges4/bucket/[0-9a-f]{40}/LICENSE')


def custom_download(manifest):
  """Return the single v1 payload, or None for an ordinary manifest."""
  comments = manifest.get('##', [])
  comments = comments if isinstance(comments, list) else [comments]
  records = [c for c in comments if isinstance(c, str) and c.startswith('gesu-download-')]
  if not records:
    return None
  match = RECORD.fullmatch(records[0]) if len(records) == 1 else None
  if not match:
    raise ValueError('Invalid or unsupported custom download record')
  profile, url, digest = match.groups()
  if ('architecture' in manifest or not isinstance(manifest.get('url'), str)
      or not PLACEHOLDER.fullmatch(manifest['url'])
      or not isinstance(manifest.get('hash'), str)
      or not re.fullmatch(r'[0-9a-f]{64}', manifest['hash'])):
    raise ValueError('Custom download v1 requires one pinned bucket LICENSE placeholder')
  parts = urlsplit(url)
  if (parts.scheme != 'https' or not parts.hostname or parts.username or parts.password
      or parts.query or parts.fragment
      or not re.fullmatch(r'[A-Za-z0-9][A-Za-z0-9._-]*', parts.path.rsplit('/', 1)[-1])):
    raise ValueError('Invalid custom HTTPS download URL')
  return {'url': url, 'hash': digest, 'profile': profile, 'policy': 'lookup-only'}


def download_nodes(manifest):
  """Yield the actual indexed files, never a custom package's placeholder."""
  custom = custom_download(manifest)
  if custom:
    return [('', custom)]
  return [('', manifest), *manifest.get('architecture', {}).items()]
