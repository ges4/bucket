"""Offline regression tests for the unified Excavator report."""
import io
import json
import os
import subprocess
import sys
import tempfile
import unittest
from contextlib import redirect_stdout
from pathlib import Path
from unittest.mock import patch

import excavator_report as report


class DiagnosticTests(unittest.TestCase):
  def parse(self, *lines, stage='stock', skipped=()):
    return report.parse(stage, lines, {'https://www.byond.com/': ['BYOND-516', 'BYOND-Beta']}, skipped)[0]

  def test_upstream_403_fallback_is_visible_not_github_rate_limit(self):
    events = self.parse(
      'The remote server returned an error: (403) Forbidden.',
      'URL https://www.byond.com/ is not valid. Falling back to checkver.script ...',
    )
    self.assertEqual(len(events), 1)
    self.assertEqual(events[0].category, 'Upstream HTTP 403')
    self.assertEqual(events[0].app, 'BYOND-516, BYOND-Beta')
    self.assertEqual(events[0].severity, 'warning')

  def test_github_rate_limit_and_auth_are_errors(self):
    events = self.parse(
      'Example: The remote server returned an error: (403) Forbidden.',
      'URL https://api.github.com/repos/example/project/releases/latest is not valid',
      'Example2: HTTP Error 401: Unauthorized',
      'Example3: API rate limit exceeded',
      'Example4: Bad credentials',
    )
    self.assertEqual([e.category for e in events], ['GitHub API 403', 'HTTP (source unknown) 401', 'Rate limit', 'Authentication'])
    self.assertTrue(all(e.severity == 'error' for e in events))

  def test_github_auth_failure_not_downgraded_by_hash_recovery(self):
    events = self.parse(
      'Autoupdating Example',
      'The remote server returned an error: (403) Forbidden.',
      'URL https://api.github.com/repos/example/project/releases/latest is not valid',
      'Could not find hash in https://api.github.com/repos/example/project/releases/latest',
      'Computed hash: abc',
      'Writing updated Example manifest',
    )
    self.assertEqual([e.severity for e in events], ['error', 'warning'])

  def test_rate_limit_with_url_on_next_line(self):
    events = self.parse(
      'Example: The remote server returned an error: (429) Too Many Requests.',
      'URL https://api.github.com/repos/foo/bar/releases/latest is not valid',
    )
    self.assertEqual(events[0].category, 'GitHub API 429')

  def test_regex_and_script_skip(self):
    events = self.parse(
      "Example: couldn't match 'v([0-9]+)' in https://example.com/",
      "WARNING: Script: checkver failed, skipped: bad result",
      "Script: couldn't retrieve content from the output of script",
      skipped={'Script'},
    )
    self.assertEqual([(e.app, e.category) for e in events], [('Example', 'Version lookup failed')])

  def test_checkver_deferral_only_covers_its_empty_result(self):
    empty_result = "couldn't retrieve content from the output of script"
    events = self.parse(
      'WARNING: Canary: checkver deferred: architectures disagree',
      f'Other: {empty_result}',
      f'Canary: {empty_result}',
      f'Canary: {empty_result}',
    )
    self.assertEqual([(e.app, e.severity) for e in events], [
      ('Canary', 'warning'), ('Other', 'error'), ('Canary', 'error'),
    ])

  def test_retry_is_visible_without_failing_successful_check(self):
    events = self.parse('EXCAVATOR_HTTP_RETRY api.github.com 503 2/3 2s', 'Example: 1.0')
    self.assertEqual([(e.category, e.severity) for e in events], [('HTTP retry', 'warning')])

  def test_http_skip_is_not_duplicated_or_unattributed(self):
    warning = 'WARNING: EVEMon: checkver failed, skipped: Response status code does not indicate success: 503 (Backend.max_conn reached).'
    self.assertFalse(self.parse(warning, "EVEMon: couldn't retrieve content from the output of script", skipped={'EVEMon'}))
    event, = self.parse(warning)
    self.assertEqual((event.app, event.severity), ('EVEMon', 'error'))

  def test_missing_skip_file_still_detected(self):
    event, = self.parse('WARNING: Script: checkver failed, skipped: bad result')
    self.assertEqual(event.app, 'Script')
    self.assertEqual(event.severity, 'error')

  def test_hash_fallback_requires_computed_hash(self):
    events = self.parse(
      'Autoupdating Example',
      'Could not find hash in https://example.com/SHA256SUMS',
      'Computed hash: 123',
      'Could not find hash in https://example.com/arm64/SHA256SUMS',
      'Writing updated Example manifest',
    )
    self.assertEqual([e.severity for e in events], ['warning', 'error'])
    self.assertTrue(all(e.app == 'Example' for e in events))

  def test_checksum_retained_is_error(self):
    event, = self.parse('WARNING: App: download failed, line kept as it was: timeout', stage='checksums')
    self.assertEqual(event.severity, 'error')

  def test_eol_context_and_failed_version(self):
    events = self.parse(
      'EXCAVATOR_CHECKVER_BEGIN EolApp',
      'The remote server returned an error: (503) Service Unavailable.',
      'URL https://example.com/ is not valid. Falling back to checkver.script ...',
      'EXCAVATOR_CHECKVER_END',
      'Missing: error the manifest has no checkver',
      'EolApp: error no version',
      stage='eol',
    )
    self.assertEqual([(e.app, e.severity) for e in events], [('EolApp', 'warning'), ('Missing', 'warning'), ('EolApp', 'error')])

  def test_plain_success_and_debug_not_errors(self):
    events, writes = report.parse('stock', [
      'GITHUB API RATE LIMIT: {"limit":5000,"remaining":403,"used":4597}',
      'Example: 4.0.3 (scoop version is 4.0.2) autoupdate available',
      'Autoupdating Example', 'Writing updated Example manifest', 'Writing updated Example manifest',
      'Example: 403',
    ], {}, {})
    self.assertFalse(events)
    self.assertEqual(writes, {'Example'})

  def test_secrets_and_annotation_injection(self):
    with patch.dict(os.environ, {'GITHUB_TOKEN': 'test-token-value'}):
      detail = 'https://test-token-value@github.com/foo?signature=secret\n::error::not a command'
      event = report.Event('error', 'stock', 'Example', 'Diagnostic', detail)
      rendered = report.annotation(event)
      self.assertNotIn('secret', rendered)
      self.assertNotIn('test-token-value', rendered)
      self.assertNotIn('\n', rendered)
      self.assertNotIn('<script>', report.markdown('<script>'))

  def test_missing_token_never_calls_gh(self):
    with tempfile.TemporaryDirectory() as tmp, patch.dict(os.environ, {'GITHUB_TOKEN': ''}), patch('subprocess.run') as run:
      result = report.rate(Path(tmp), 'start')
      self.assertIn('error', result)
      run.assert_not_called()

  def test_rate_uses_explicit_token(self):
    payload = {'resources': {'core': {'limit': 5000, 'remaining': 4900, 'used': 100, 'reset': 1}}}
    with tempfile.TemporaryDirectory() as tmp, patch.dict(os.environ, {'GITHUB_TOKEN': 'token'}), patch('subprocess.run') as run:
      run.return_value = subprocess.CompletedProcess([], 0, json.dumps(payload), '')
      self.assertEqual(report.rate(Path(tmp), 'end')['remaining'], 4900)
      self.assertEqual(run.call_args.kwargs['env']['GH_TOKEN'], 'token')

  def test_native_exit_and_live_capture(self):
    with tempfile.TemporaryDirectory() as tmp, redirect_stdout(io.StringIO()):
      path = Path(tmp)
      code = report.run_capture(path, 'checksums', [sys.executable, '-c', "print('HTTP Error 503: Service Unavailable'); raise SystemExit(7)"])
      self.assertEqual(code, 7)
      self.assertEqual((path / 'checksums.exit').read_text(), '7')
      self.assertIn('HTTP Error 503', (path / 'checksums.log').read_text())

  def test_retry_uses_only_exact_selected_failures(self):
    errors = self.parse('LibreWolf: The remote server returned an error: (403) Forbidden.',
                        'URL https://librewolf.dev/api/v1/repos/librewolf/bsys6/releases/latest is not valid')
    for severity, stage, app in [('error', 'stock', 'librewolf'), ('warning', 'stock', 'Good'),
                                 ('error', 'stock', 'Outside'), ('error', 'stock', 'Good, Other'),
                                 ('error', 'launcher', 'Launcher-Test'), ('error', 'rate', 'Good'),
                                 ('error', 'checkver', 'Skipped'), ('error', 'stock', '(unknown)')]:
      errors.append(report.Event(severity, stage, app, 'test', ''))
    selected = ['LibreWolf', 'Good', 'Other', 'Launcher-Test', 'Skipped']
    self.assertEqual(report.failed_apps(errors, selected), ['Launcher-Test', 'LibreWolf', 'Skipped'])

  def test_retry_roundtrip(self):
    with tempfile.TemporaryDirectory() as tmp:
      root = Path(tmp)
      env = {'GITHUB_RUN_ID': '123', 'GITHUB_RUN_ATTEMPT': '2', 'GITHUB_REF': 'refs/heads/main',
             'GITHUB_OUTPUT': str(root / 'output'), 'GITHUB_ENV': str(root / 'env'),
             'GITHUB_REPOSITORY': 'owner/bucket'}
      (root / 'selected.json').write_text('["LibreWolf", "Good"]')
      rows = []
      with patch.dict(os.environ, env):
        report.save_retry(root, self.parse('LibreWolf: The remote server returned an error: (403) Forbidden.',
                                          'URL https://librewolf.dev/api is not valid'), rows)
        self.assertIn('retry=true', (root / 'output').read_text())
        self.assertIn('Re-run failed jobs', ' '.join(rows))
        (root / 'previous').mkdir()
        (root / 'failed.json').rename(root / 'previous' / 'failed.json')
        os.environ['GITHUB_RUN_ATTEMPT'] = '3'
        with patch.object(subprocess, 'run') as download:
          report.restore_retry(root)
          self.assertIn('excavator-failed-2', download.call_args.args[0])
        self.assertEqual((root / 'env').read_text(), 'EXCAVATOR_APP=LibreWolf\n')

  def test_retry_cannot_expand_scope(self):
    with tempfile.TemporaryDirectory() as tmp, patch.object(subprocess, 'run'):
      root = Path(tmp)
      (root / 'previous').mkdir()
      env = {'GITHUB_RUN_ID': '123', 'GITHUB_RUN_ATTEMPT': '2', 'GITHUB_REF': 'refs/heads/main',
             'GITHUB_ENV': str(root / 'env'), 'GITHUB_REPOSITORY': 'owner/bucket'}
      with patch.dict(os.environ, env):
        with self.assertRaises(FileNotFoundError):
          report.restore_retry(root)
        for apps in ([], ['*'], ['Fast,*'], ['Fast\nFORCE=true'], ['Old?'], 'Old', [None]):
          data = {'run': '123', 'attempt': '1', 'apps': apps}
          (root / 'previous' / 'failed.json').write_text(json.dumps(data))
          with self.assertRaises(ValueError):
            report.restore_retry(root)
        for key in ('attempt', 'run'):
          data = {'run': '123', 'attempt': '1', 'apps': ['Fast'], key: '999'}
          (root / 'previous' / 'failed.json').write_text(json.dumps(data))
          with self.assertRaises(ValueError):
            report.restore_retry(root)
        self.assertFalse((root / 'env').exists())

  def test_report_success_and_failure(self):
    with tempfile.TemporaryDirectory() as tmp, redirect_stdout(io.StringIO()):
      path = Path(tmp)
      summary = path / 'summary.md'
      with patch.dict(os.environ, {'GITHUB_STEP_SUMMARY': str(summary), 'CHECKVER_FAILURES': str(path / 'skips')}):
        for label, used in [('start', 4), ('end', 258)]:
          (path / f'rate-{label}.json').write_text(json.dumps({'limit': 5000, 'remaining': 5000-used, 'used': used, 'reset': 1}))
        (path / 'eol.exit').write_text('0')
        (path / 'eol.log').write_text('Example: current 1.0\n')
        (path / 'eol-changes.json').write_text('[]')
        self.assertEqual(report.report(path, {'eol': 'success'}, True), 0)
        self.assertIn('254', summary.read_text(encoding='utf-8'))
        (path / 'skips').write_text('Example: failed\n')
        self.assertEqual(report.report(path, {'eol': 'success'}, True), 1)
        self.assertIn('Checkver script skipped', summary.read_text(encoding='utf-8'))

  def test_rate_window_change_and_stock_measurement(self):
    before = {'limit': 5000, 'remaining': 5000, 'used': 0, 'reset': 1}
    after = {'limit': 5000, 'remaining': 4750, 'used': 250, 'reset': 2}
    self.assertIsNone(report.quota_delta(before, after))
    stock_before = {'limit': 5000, 'remaining': 4999, 'used': 1, 'reset': 2}
    self.assertEqual(report.quota_delta(stock_before, after), 249)
    self.assertIsNone(report.quota_delta(after, stock_before))
    with tempfile.TemporaryDirectory() as tmp:
      log = Path(tmp) / 'stock.log'
      log.write_text('GITHUB API RATE LIMIT: ' + json.dumps(stock_before) + '\n'
                     + 'GITHUB API RATE LIMIT: invalid\n'
                     + 'GITHUB API RATE LIMIT: ' + json.dumps(after) + '\n')
      self.assertEqual(report.stock_rate_samples(log), [stock_before, after])

  def test_success_without_capture_is_not_green(self):
    with tempfile.TemporaryDirectory() as tmp, redirect_stdout(io.StringIO()), patch.dict(os.environ, {'GITHUB_STEP_SUMMARY': '', 'CHECKVER_FAILURES': ''}):
      # An absent failure-list path must not be interpreted as a file.
      self.assertEqual(report.report(Path(tmp), {'stock': 'success'}, True), 1)


if __name__ == '__main__':
  unittest.main()
