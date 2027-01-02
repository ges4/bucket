"""Capture maintenance stages and publish a diagnostic summary without querying job logs."""
import argparse
import html
import json
import os
import re
import subprocess
import sys
import uuid
from collections import defaultdict
from dataclasses import dataclass
from pathlib import Path
from urllib.parse import urlsplit

ANSI = re.compile(r'\x1b\[[0-?]*[ -/]*[@-~]')
URL = re.compile(r'https?://[^\s<>"]+', re.IGNORECASE)
HTTP = re.compile(
  r'\b(?:HTTP(?: error| status(?: code)?)?|status code(?: does not indicate success)?|returned an error)'
  r'\s*[:=]?\s*\(?([45]\d\d)\b|\b([45]\d\d)\s+'
  r'(?:Forbidden|Unauthorized|Not Found|Too Many Requests|Service Unavailable|Bad Gateway|Internal Server Error|Gateway Timeout)\b',
  re.IGNORECASE,
)
APP = r'[\w.+-]+'
STAGES = ('tier', 'launcher', 'rehash', 'stock', 'checksums', 'eol', 'handoff')


def clean(line):
  line = ANSI.sub('', line).replace('\x00', '')
  for key in ('GITHUB_TOKEN', 'GH_TOKEN', 'SCOOP_GH_TOKEN'):
    token = os.environ.get(key)
    if token:
      line = line.replace(token, '[redacted]')
  line = re.sub(r'\b(?:gh[pousr]_[A-Za-z0-9_]+|github_pat_[A-Za-z0-9_]+)\b', '[redacted]', line)
  line = re.sub(r'(https?://)[^/\s@]+@', r'\1[redacted]@', line)
  return line


def safe_detail(line):
  # Do not publish signed download URLs or query credentials in summary/annotations.
  return URL.sub(lambda m: re.sub(r'[?#].*', '?[redacted]', m.group()), clean(line)).replace('\r', ' ').replace('\n', ' ')[:1000]


def source_kind(line):
  hosts = set()
  for match in URL.finditer(line):
    try:
      hosts.add(urlsplit(match.group()).hostname)
    except ValueError:
      pass
  if 'api.github.com' in hosts:
    return 'GitHub API'
  return 'Upstream HTTP' if hosts else 'HTTP (source unknown)'


def http_category(line):
  if re.search(r'\b(?:API rate limit exceeded|secondary rate limit|rate limit exceeded)\b', line, re.IGNORECASE):
    return 'Rate limit'
  if re.search(r'\b(?:Bad credentials|requires authentication|authentication (?:is )?required|authentication failed|invalid (?:credentials|token)|token expired|Resource not accessible by integration)\b', line, re.IGNORECASE):
    return 'Authentication'
  status = HTTP.search(line)
  return f'{source_kind(line)} {(status.group(1) or status.group(2))}' if status else None


@dataclass
class Event:
  severity: str
  stage: str
  app: str
  category: str
  detail: str


def manifest_sources(root):
  sources = defaultdict(set)
  for path in (root / 'bucket').glob('*.json'):
    manifest = json.loads(path.read_text(encoding='utf-8-sig'))
    check = manifest.get('checkver')
    if not check:
      continue
    config = check if isinstance(check, dict) else {}
    github = config.get('github') or (manifest.get('homepage') if check == 'github' else None)
    url = config.get('url') or manifest.get('homepage')
    if github:
      url = re.sub(r'^https://(?:www\.)?github\.com/', 'https://api.github.com/repos/', github)
      if re.fullmatch(r'https://api\.github\.com/repos/[^/]+/[^/]+/?', url):
        url = url.rstrip('/') + '/releases/latest'
    if isinstance(url, str):
      sources[url].add(path.stem)
  return {url: sorted(apps) for url, apps in sources.items()}


def parse(stage, lines, sources, skipped):
  events = []
  app = ''
  pending_http = None
  deferred = set()
  fallbacks = []
  hash_http = []
  writes = set()

  def add(severity, category, detail, name=None):
    events.append(Event(severity, stage, (app if name is None else name) or '(unknown)', category, safe_detail(detail)))

  def critical(category):
    return category in ('Authentication', 'Rate limit', 'GitHub API 401', 'GitHub API 403')

  def finish_hashes(recovered=False):
    for category, detail in hash_http:
      add('warning' if recovered and not critical(category) else 'error', category, detail)
    hash_http.clear()
    for detail in fallbacks:
      add('warning' if recovered else 'error', 'Hash fallback' if recovered else 'Hash lookup failed', detail)
    fallbacks.clear()

  for raw in lines:
    line = clean(raw).strip()
    if not line:
      continue
    if pending_http and line.startswith(('Autoupdating ', 'Writing updated ', 'No updates for ', 'EXCAVATOR_CHECKVER_', 'Computed hash:')):
      detail, name = pending_http
      add('error', http_category(detail), detail, name or app)
      pending_http = None
    marker = re.fullmatch(r'EXCAVATOR_CHECKVER_BEGIN (' + APP + ')', line)
    if marker:
      app = marker[1]
      continue
    if line == 'EXCAVATOR_CHECKVER_END':
      app = ''
      continue
    m = re.fullmatch(r'Autoupdating (' + APP + ')', line)
    if m:
      finish_hashes()
      app = m[1]
      continue
    m = re.fullmatch(r'Writing updated (' + APP + ') manifest|No updates for (' + APP + ')', line)
    if m:
      if m[1]:
        writes.add(m[1])
      finish_hashes()
      app = ''
      continue
    if line.startswith('Could not find hash in '):
      fallbacks.append(line)
      continue
    if line.startswith('Computed hash:'):
      finish_hashes(recovered=True)
      continue
    # Native checkver splits the status and URL across two lines, sometimes with a package prefix.
    m = re.match(r'^(' + APP + r'): (.*)$', line)
    named = m[1] if m and m[1] not in ('WARNING', 'ERROR', 'INFO', 'HTTP', 'DEBUG', 'Exception') else ''
    body = m[2] if named else line
    if pending_http:
      detail, name = pending_http
      pending_name = name
      pending_http = None
      if body.startswith('URL ') and ' is not valid' in body:
        url = body[4:].split(' is not valid', 1)[0]
        candidates = sources.get(url, [])
        name = name or app or (', '.join(candidates) if candidates else '(unknown)')
        fallback = 'Falling back to checkver.script' in body
        full = detail + ' — ' + body
        category = http_category(full)
        if app and stage == 'stock' and not fallback and not named and not pending_name:
          # A hash-source error is only recovered if the download computes a hash.
          hash_http.append((category, full))
        else:
          add('warning' if fallback and not critical(category) else 'error', category, full, name)
        continue
      add('error', http_category(detail), detail, name or app)
    retry = re.fullmatch(r'EXCAVATOR_HTTP_RETRY ([\w.:-]+) (403|429|502|503|504) ([23]/3) ([\d.]+)s', line)
    if retry:
      add('warning', 'HTTP retry', f'{retry[1]}: HTTP {retry[2]}, attempt {retry[3]} after {retry[4]}s', app)
      continue
    defer = re.fullmatch(r'WARNING: (' + APP + r'): checkver deferred: (.*)', line)
    if defer:
      deferred.add(defer[1])
      add('warning', 'Version lookup deferred', defer[2], defer[1])
      continue
    # A recorded checkver skip is authoritative even when its reason contains HTTP status.
    skip = re.search(r'(' + APP + r'): checkver failed, skipped: (.*)', line)
    if skip:
      if skip[1] not in skipped:
        add('error', http_category(skip[2]) or 'Checkver script skipped', skip[2], skip[1])
      continue
    category = http_category(body)
    if category and ('returned an error' in body or 'Response status code' in body) and not URL.search(body):
      pending_http = (body, named)
      continue
    if body.startswith(("couldn't ", 'invalid version ', "'replace' requires")):
      empty_script = body.startswith("couldn't retrieve content from the output of script")
      if not empty_script or (named not in skipped and named not in deferred):
        add('error', 'Version lookup failed', body, named or app)
      deferred.discard(named)
      app = ''
    elif stage == 'eol' and named and body.startswith('error '):
      reason = body[6:].strip()
      add('warning' if reason == 'the manifest has no checkver' else 'error', category or 'EOL check failed', reason, named)
    elif category:
      add('error', category, body, named or app)
    elif body.startswith('URL ') and ' is not valid' in body:
      url = body[4:].split(' is not valid', 1)[0]
      candidates = sources.get(url, [])
      fallback = 'Falling back to checkver.script' in body
      add('warning' if fallback else 'error', 'URL lookup failed', body, named or app or ', '.join(candidates))
    elif re.search(r'\b(?:timed out|timeout expired|connection refused|could not resolve host|name resolution failure)\b', body, re.IGNORECASE):
      add('error' if not line.startswith('WARNING:') else 'warning', 'Network error', body, named or app)
    elif 'line kept as it was' in line:
      add('error', 'Checksum not refreshed', line, named or app)
    elif re.match(r'^(?:ERROR\s|WARNING:|Exception:|\w+Exception:|Traceback \(most recent call last\):|fatal:|error:|::error)', line, re.IGNORECASE):
      # Stock Scoop errors are plain Write-Host output, not PowerShell error records.
      level = 'warning' if line.startswith('WARNING:') else 'error'
      if stage == 'eol' and line.startswith('::warning title=EOL check:'):
        continue
      add(level, 'Diagnostic', line, app)
  if pending_http:
    detail, name = pending_http
    add('error', http_category(detail), detail, name or app)
  finish_hashes()
  return events, writes


def run_capture(directory, stage, command):
  if stage == 'stock':
    # Tier selection has removed other manifests, including Launcher snapshot packages.
    (directory / 'sources.json').write_text(json.dumps(manifest_sources(Path.cwd())), encoding='utf-8')
  log = directory / (stage + '.log')
  # Relay untrusted upstream output without permitting workflow-command injection.
  marker = uuid.uuid4().hex
  actions = os.environ.get('GITHUB_ACTIONS') == 'true'
  if actions:
    print('::stop-commands::' + marker, flush=True)
  code = 1
  try:
    with log.open('w', encoding='utf-8') as out:
      try:
        with subprocess.Popen(command, stdout=subprocess.PIPE, stderr=subprocess.STDOUT,
                              text=True, encoding='utf-8', errors='replace',
                              env={**os.environ, 'PYTHONUTF8': '1', 'PYTHONUNBUFFERED': '1'}) as process:
          for line in process.stdout:
            line = clean(line).rstrip('\r\n')
            print(line, flush=True)
            out.write(line + '\n')
          code = process.wait()
      except OSError as exc:
        out.write('ERROR ' + clean(str(exc)) + '\n')
        print(clean(str(exc)), flush=True)
  finally:
    if actions:
      print('::' + marker + '::', flush=True)
    (directory / (stage + '.exit')).write_text(str(code), encoding='utf-8')
  if stage == 'tier' and code == 0:
    selected = [p.stem for p in Path('bucket').glob('*.json')]
    (directory / 'selected.json').write_text(json.dumps(selected), encoding='utf-8')
  return code


def git(*args):
  return subprocess.run(['git', *args], check=True, capture_output=True, text=True, encoding='utf-8', timeout=60).stdout.strip()


def rate(directory, label):
  # Never let gh fall back to a stored or anonymous credential.
  token = os.environ.get('GITHUB_TOKEN')
  result = {}
  if not token or not token.strip():
    result['error'] = 'GitHub API authentication is required.'
  else:
    try:
      response = subprocess.run(['gh', 'api', 'rate_limit'], env={**os.environ, 'GH_TOKEN': token, 'GH_HOST': 'github.com', 'GH_PROMPT_DISABLED': '1'},
                                capture_output=True, text=True, encoding='utf-8', timeout=30, check=False)
      if response.returncode:
        result['error'] = safe_detail('https://api.github.com/rate_limit: ' + (response.stderr.strip() or 'Rate limit request failed.'))
      else:
        core = json.loads(response.stdout)['resources']['core']
        result = {key: int(core[key]) for key in ('limit', 'remaining', 'used', 'reset')}
    except (OSError, ValueError, KeyError, subprocess.TimeoutExpired) as exc:
      result['error'] = safe_detail(str(exc))
  (directory / ('rate-' + label + '.json')).write_text(json.dumps(result), encoding='utf-8')
  return result


def quota_delta(before, after):
  """Return exact quota consumption only for a comparable reset window."""
  if not all(key in before and key in after for key in ('used', 'reset', 'limit')):
    return None
  if before['reset'] != after['reset'] or before['limit'] != after['limit'] or after['used'] < before['used']:
    return None
  return after['used'] - before['used']


def stock_rate_samples(path):
  """Read the pinned action's own before/after core counters, if present."""
  if not path.is_file():
    return []
  samples = []
  for line in path.read_text(encoding='utf-8').splitlines():
    match = re.fullmatch(r'GITHUB API RATE LIMIT:\s*(\{.*\})', clean(line).strip())
    if not match:
      continue
    try:
      core = json.loads(match[1])
      if all(type(core.get(key)) is int for key in ('limit', 'remaining', 'used', 'reset')):
        samples.append(core)
    except ValueError:
      continue
  return samples


def markdown(value):
  # Escape HTML and Markdown control characters in arbitrary upstream data.
  return re.sub(r'([\\`*_|\[\]~])', r'\\\1', html.escape(safe_detail(value)))


def annotation(event):
  detail = f'{event.app}: {event.detail}'
  detail = safe_detail(detail).replace('%', '%25').replace('\r', '%0D').replace('\n', '%0A')
  return f'::{event.severity} title=Excavator {event.category}::{detail}'


def failed_apps(errors, selected):
  # A list of candidates inferred from a shared URL is not an exact attribution.
  known = {name.casefold(): name for name in selected if re.fullmatch(APP, name)}
  return sorted({known[e.app.casefold()] for e in errors
                 if e.severity == 'error' and e.stage in ('stock', 'launcher', 'checkver')
                 and e.app.casefold() in known}, key=str.casefold)


def save_retry(directory, errors, rows):
  selection = directory / 'selected.json'
  apps = failed_apps(errors, json.loads(selection.read_text(encoding='utf-8'))) if selection.is_file() else []
  if not apps:
    rows += ['', 'No failed manifest could be identified for a targeted retry. Start a new run to choose the scope.']
    return
  attempt = os.environ['GITHUB_RUN_ATTEMPT']
  payload = {'run': os.environ['GITHUB_RUN_ID'], 'attempt': attempt, 'apps': apps}
  (directory / 'failed.json').write_text(json.dumps(payload), encoding='utf-8')
  with open(os.environ['GITHUB_OUTPUT'], 'a', encoding='utf-8') as output:
    print('retry=true', file=output)
  rows += ['', '### Retry failed manifests on latest main', '',
           'Choose **Re-run jobs → Re-run failed jobs** after the artifact upload completes.',
           'Every re-run of this job on main uses the previous attempt’s named failures and keeps the original force setting.',
           '', 'Selected for retry: ' + ', '.join(f"`{name}`" for name in apps)]


def restore_retry(directory):
  run = os.environ['GITHUB_RUN_ID']
  previous = str(int(os.environ['GITHUB_RUN_ATTEMPT']) - 1)
  if os.environ['GITHUB_REF'] != 'refs/heads/main' or int(previous) < 1:
    raise ValueError('Expected a main branch re-run.')
  target = directory / 'previous'
  subprocess.run(['gh', 'run', 'download', run, '--repo', os.environ['GITHUB_REPOSITORY'],
                  '--name', 'excavator-failed-' + previous, '--dir', str(target)],
                 check=True, timeout=90)
  data = json.loads((target / 'failed.json').read_text(encoding='utf-8'))
  if not isinstance(data, dict) or data.get('run') != run or data.get('attempt') != previous:
    raise ValueError('Retry artifact belongs to another run or attempt.')
  apps = data.get('apps')
  if not isinstance(apps, list) or not apps or not all(isinstance(n, str) and re.fullmatch(APP, n) for n in apps):
    raise ValueError('Expected a non-empty list of exact manifest names.')
  # Watch-Tiers revalidates every name against the current active manifests.
  with open(os.environ['GITHUB_ENV'], 'a', encoding='utf-8') as output:
    print('EXCAVATOR_APP=' + ','.join(apps), file=output)


def report(directory, outcomes, monthly):
  events = []
  writes = set()
  skipped = {}
  path = Path(os.environ.get('CHECKVER_FAILURES') or directory / 'checkver-failures.txt')
  if path.is_file():
    for line in path.read_text(encoding='utf-8-sig', errors='replace').splitlines():
      name, sep, detail = line.partition(': ')
      if sep:
        skipped.setdefault(name, set()).add(detail)
  sources_file = directory / 'sources.json'
  sources = json.loads(sources_file.read_text(encoding='utf-8')) if sources_file.is_file() else {}
  for name, details in skipped.items():
    for detail in sorted(details):
      events.append(Event('error', 'checkver', name, http_category(detail) or 'Checkver script skipped', detail))
  rows = ['## Excavator report', '', '| Stage | Result |', '|---|---|']
  if 'init' in outcomes:
    rows.append(f"| init | {markdown(outcomes['init'])} |")
    if outcomes['init'] == 'failure':
      events.append(Event('error', 'init', '(run)', 'Stage failed', 'Diagnostics initialization failed.'))
  for stage in STAGES:
    if stage not in outcomes:
      continue
    outcome = outcomes[stage]
    rows.append(f'| {stage} | {markdown(outcome)} |')
    log = directory / (stage + '.log')
    if log.is_file():
      parsed, written = parse(stage, log.read_text(encoding='utf-8').splitlines(), sources, skipped)
      events.extend(parsed)
      writes.update(written)
    elif outcome == 'success':
      events.append(Event('error', stage, '(run)', 'Missing log', 'Stage succeeded without a captured log.'))
    exit_file = directory / (stage + '.exit')
    if outcome == 'success' and (not exit_file.is_file() or exit_file.read_text(encoding='utf-8').strip() != '0'):
      events.append(Event('error', stage, '(run)', 'Incomplete capture', 'Successful stage has no zero exit record.'))
    if outcome == 'failure':
      events.append(Event('error', stage, '(run)', 'Stage failed', 'See the stage output.'))
  if not monthly:
    rows += ['', '### Scope', '']
    for stage, pattern, label in (
      ('tier', r'tier, checked by this run \((\d+)\):', 'Selected manifests (including aliases)'),
      ('rehash', r'^Re-hashing (\d+):', 'Forced rehash requests'),
    ):
      path = directory / (stage + '.log')
      if path.is_file():
        value = re.search(pattern, path.read_text(encoding='utf-8'), re.MULTILINE)
        if value:
          rows.append(f'- {label}: {value[1]}')
  rows += ['', '### GitHub API core rate limit', '']
  snapshots = []
  for label in ('start', 'end'):
    file = directory / ('rate-' + label + '.json')
    snap = json.loads(file.read_text(encoding='utf-8')) if file.is_file() else {'error': 'Not recorded'}
    snapshots.append(snap)
    if 'error' in snap:
      detail = snap['error']
      rows.append(f'- {label}: unavailable — {markdown(detail)}')
      events.append(Event('error' if http_category(detail) else 'warning', 'rate', '(run)', http_category(detail) or 'Rate sample unavailable', detail))
    else:
      rows.append(f"- {label}: {snap['remaining']} / {snap['limit']} remaining (used {snap['used']})")
  before, after = snapshots
  delta = quota_delta(before, after)
  if delta is not None:
    rows.append(f"- Core quota used between samples: {delta} (may include other token activity).")
  elif 'used' in before and 'used' in after:
    rows.append('- Whole-run delta unavailable: quota window or counter changed.')
    rows.append(f"- End-window consumption: {after['used']} units (not necessarily all used by this run).")
  else:
    rows.append('- Whole-run delta unavailable: missing sample.')
  stock = stock_rate_samples(directory / 'stock.log')
  if len(stock) >= 2:
    delta = quota_delta(stock[0], stock[-1])
    if delta is not None:
      rows.append(f"- Core quota used during stock Excavate: {delta} (may include other token activity).")
    else:
      rows.append('- Stock Excavate delta unavailable: quota window or counter changed.')
  if monthly:
    changes_file = directory / 'eol-changes.json'
    if changes_file.is_file():
      changes = json.loads(changes_file.read_text(encoding='utf-8-sig'))
      rows += ['', '### EOL packages', '', '| Package | Action | Detail |', '|---|---|---|']
      for change in changes:
        rows.append('| ' + ' | '.join(markdown(str(change[key])) for key in ('Name', 'Action', 'Detail')) + ' |')
      if not changes:
        rows.append('| — | No changes | — |')
    elif outcomes.get('eol') == 'success':
      rows += ['', 'EOL change report was not recorded.']
      events.append(Event('error', 'eol', '(run)', 'Missing result', 'EOL change report was not recorded.'))
  else:
    rows += ['', '### Manifest changes', '']
    start_file = directory / 'start.txt'
    try:
      start = start_file.read_text(encoding='utf-8').strip()
      rows.append(f'- Checked out commit: `{start}`')
      head = git('rev-parse', 'HEAD')
      changes = [Path(p).stem for p in git('diff', '--name-only', start, head, '--', 'bucket').splitlines() if p.endswith('.json')]
      rows.append(f'- {len(changes)} manifest(s) differ between start and local HEAD (includes concurrent branch changes).')
      rows.extend('- ' + markdown(name) for name in changes)
      rows.append(f'- {len(writes)} distinct manifests reported written by stock Scoop (including unchanged rewrites).')
      ref = os.environ['GITHUB_REF_NAME']
      remote = git('ls-remote', '--exit-code', 'origin', 'refs/heads/' + ref).split()[0]
      published = remote == head or subprocess.run(['git', 'merge-base', '--is-ancestor', head, remote], capture_output=True, check=False).returncode == 0
      rows.append('- Publication: ' + ('local HEAD is present on the remote branch.' if published else 'local HEAD could not be verified on the remote branch.'))
      if not published:
        events.append(Event('warning', 'publication', '(run)', 'Publication unverified', 'Remote branch does not match local HEAD or the remote commit is not available locally.'))
    except (OSError, subprocess.SubprocessError, KeyError, IndexError) as exc:
      rows.append('- Changes/publication unavailable.')
      events.append(Event('warning', 'publication', '(run)', 'Publication unverified', str(exc)))
  return write_diagnostics(directory, events, rows, monthly)


def write_diagnostics(directory, events, rows, monthly):
  grouped = {}
  for event in events:
    key = (event.severity, event.stage, event.app, event.category, event.detail)
    grouped.setdefault(key, [event, 0])[1] += 1
  unique = [pair[0] for pair in grouped.values()]
  errors = [e for e in unique if e.severity == 'error']
  warnings = [e for e in unique if e.severity == 'warning']
  rows += ['', f'### Diagnostics: {len(errors)} errors, {len(warnings)} warnings', '',
           'Unattributed events are marked unknown; a shared URL may identify several candidates. Log-based detection is limited to recognizable output.', '']
  if errors and not monthly and os.environ.get('GITHUB_REF') == 'refs/heads/main' and os.environ.get('GITHUB_OUTPUT'):
    save_retry(directory, errors, rows)
  for group, title in ((errors, 'Errors'), (warnings, 'Warnings')):
    if group:
      rows += [f'#### {title}', '']
      for event in group:
        count = grouped[(event.severity, event.stage, event.app, event.category, event.detail)][1]
        suffix = f' ({count} occurrences)' if count > 1 else ''
        rows.append(f'- **{markdown(event.app)}** ({markdown(event.stage)}, {markdown(event.category)}): {markdown(event.detail)}{suffix}')
        print(annotation(event))
      rows.append('')
  summary = '\n'.join(rows) + '\n'
  if os.environ.get('GITHUB_STEP_SUMMARY'):
    with open(os.environ['GITHUB_STEP_SUMMARY'], 'a', encoding='utf-8') as out:
      out.write(summary)
  else:
    print(summary)
  return int(bool(errors))


def main():
  if hasattr(sys.stdout, 'reconfigure'):
    sys.stdout.reconfigure(encoding='utf-8', errors='replace')
  parser = argparse.ArgumentParser(description=__doc__)
  sub = parser.add_subparsers(dest='mode', required=True)
  sub.add_parser('init')
  sub.add_parser('retry')
  run = sub.add_parser('run')
  run.add_argument('stage', choices=STAGES)
  run.add_argument('command', nargs=argparse.REMAINDER)
  finish = sub.add_parser('report')
  finish.add_argument('--monthly', action='store_true')
  finish.add_argument('outcomes', nargs='*')
  args = parser.parse_args()
  directory = Path(os.environ['RUNNER_TEMP']) / 'excavator-diagnostics'
  directory.mkdir(exist_ok=True)
  if args.mode == 'retry':
    try:
      restore_retry(directory)
    except (OSError, ValueError, KeyError, TypeError, subprocess.SubprocessError) as exc:
      print(f'Cannot restore failed manifests: {exc}. Start a new run with an explicit app selection.', file=sys.stderr)
      return 1
    return 0
  if args.mode == 'init':
    (directory / 'start.txt').write_text(git('rev-parse', 'HEAD'), encoding='utf-8')
    (directory / 'sources.json').write_text(json.dumps(manifest_sources(Path.cwd())), encoding='utf-8')
    sample = rate(directory, 'start')
    # A missing/invalid token must not permit an anonymous fallback.
    return int('error' in sample and (not os.environ.get('GITHUB_TOKEN', '').strip() or http_category(sample['error']) in ('Authentication', 'Rate limit', 'GitHub API 401', 'GitHub API 403')))
  if args.mode == 'run':
    return run_capture(directory, args.stage, args.command)
  rate(directory, 'end')
  return report(directory, dict(item.split('=', 1) for item in args.outcomes), args.monthly)


if __name__ == '__main__':
  raise SystemExit(main())
