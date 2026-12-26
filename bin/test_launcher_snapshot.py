import json
import os
import tempfile
import unittest
import io
import subprocess
from unittest.mock import Mock, patch
from urllib.error import HTTPError
from pathlib import Path
from launcher_snapshot import API, BASE, plan, fetch, rewrite, hide, build_plan, git


class PlannerTests(unittest.TestCase):
  def setUp(self):
    self.tmp = tempfile.TemporaryDirectory()
    self.addCleanup(self.tmp.cleanup)
    self.root = Path(self.tmp.name)
    self.name = 'Launcher-Phantom_S024R.bin'
    self.manifest = {'version': '3.1.0', 'url': BASE + '3.1.0/' + self.name, 'hash': 'a'*64, 'checkver': {'github': API}, 'autoupdate': {'url': BASE + '$version/' + self.name, 'hash': {'url': API.replace('latest', 'tags/$version')}}}
    self.path = self.root / 'Launcher-Phantom-S024R.json'
    self.path.write_text(json.dumps(self.manifest))
    self.release = {'tag_name': '3.1.0', 'draft': False, 'prerelease': False, 'assets': [{'name': self.name, 'digest': 'sha256:'+'a'*64, 'browser_download_url': self.manifest['url']}]}

  def test_current(self):
    self.assertEqual(plan(self.root, self.release)[0]['status'], 'current')

  def test_changed_hash(self):
    self.release['assets'][0]['digest'] = 'sha256:'+'b'*64
    self.assertEqual(plan(self.root, self.release)[0]['status'], 'update')

  def test_new(self):
    self.release['tag_name'] = '3.2.0'
    self.release['assets'][0]['browser_download_url'] = BASE+'3.2.0/'+self.name
    self.assertEqual(plan(self.root, self.release)[0]['status'], 'update')

  def test_downgrade(self):
    self.release['tag_name'] = '3.0.0'
    self.assertEqual(plan(self.root, self.release)[0]['status'], 'error')

  def test_missing(self):
    self.release['assets'] = []
    self.assertEqual(plan(self.root, self.release)[0]['status'], 'error')

  def test_duplicate(self):
    self.release['assets'] *= 2
    self.assertEqual(plan(self.root, self.release)[0]['status'], 'error')

  def test_bad_digest(self):
    self.release['assets'][0]['digest'] = None
    self.assertEqual(plan(self.root, self.release)[0]['status'], 'error')

  def test_wrong_url(self):
    self.release['assets'][0]['browser_download_url'] = 'https://example.org/a.bin'
    self.assertEqual(plan(self.root, self.release)[0]['status'], 'error')

  def test_read_only(self):
    before = self.path.read_bytes()
    (self.root/'Launcher-All.json').write_text('{}')
    (self.root/'Other.json').write_text('{}')
    self.assertEqual(len(plan(self.root, self.release)), 1)
    self.assertEqual(self.path.read_bytes(), before)

  def test_prerelease(self):
    self.release['prerelease'] = True
    with self.assertRaises(ValueError):
      plan(self.root, self.release)


  def test_rewrite_crlf(self):
    original = (json.dumps(self.manifest, indent=4) + '\n').replace('\n', '\r\n').encode()
    self.path.write_bytes(original)
    self.release['assets'][0]['digest'] = 'sha256:' + 'b'*64
    changed = rewrite(self.path, plan(self.root, self.release)[0])
    self.assertEqual(changed, original.replace(b'a'*64, b'b'*64))
    self.assertEqual(self.path.read_bytes(), original)

  def test_select_empty_no_fetch(self):
    from unittest.mock import patch
    with patch('launcher_snapshot.fetch') as mocked:
      self.assertEqual(build_plan(self.root, ['Launcher-Other']), [])
      mocked.assert_not_called()

  def test_fetch_failure_keeps_rows(self):
    from unittest.mock import patch
    with patch('launcher_snapshot.fetch', side_effect=OSError('offline')):
      rows = build_plan(self.root)
    self.assertEqual(rows[0]['status'], 'error')
    self.assertEqual(rows[0]['app'], self.path.stem)


class SparseTests(unittest.TestCase):
  def test_hide_preserves_other_tier(self):
    with tempfile.TemporaryDirectory() as temp:
      root = Path(temp)
      git(root, 'init', '-q')
      git(root, 'config', 'user.name', 'test')
      git(root, 'config', 'user.email', 'test@example.invalid')
      bucket = root / 'bucket'
      bucket.mkdir()
      paths = [bucket / n for n in ('Launcher-A.json', 'Other.json', 'Hidden.json')]
      for p in paths:
        p.write_text('{}')
      git(root, 'add', '.')
      git(root, 'commit', '-qm', 'fixture')
      git(root, 'sparse-checkout', 'set', '--no-cone', '--stdin', input='/*\n/bucket/**\n!/bucket/Hidden.json\n')
      hide(root, [paths[0]])
      self.assertFalse(paths[0].exists())
      self.assertTrue(paths[1].exists())
      self.assertFalse(paths[2].exists())
      self.assertEqual(git(root, 'status', '--porcelain'), '')


class FetchTests(unittest.TestCase):
  def setUp(self):
    env = patch.dict(os.environ, {'GITHUB_TOKEN': 'fake-token', 'GH_TOKEN': '', 'SCOOP_GH_TOKEN': ''})
    env.start()
    self.addCleanup(env.stop)

  def test_missing_token_never_contacts_api(self):
    with patch.dict(os.environ, {'GITHUB_TOKEN': ''}):
      opener = Mock()
      with self.assertRaisesRegex(ValueError, 'authentication is required'):
        fetch(opener=opener)
      opener.open.assert_not_called()

  def check_fetch(self, errors, expected_delays, succeeds=True):
    opener = Mock()
    opener.open.side_effect = errors + [io.BytesIO(b'{"ok": true}')]
    sleep = Mock()
    if succeeds:
      self.assertEqual(fetch(opener=opener, sleep=sleep, clock=lambda: 1000), {'ok': True})
    else:
      with self.assertRaises(HTTPError):
        fetch(opener=opener, sleep=sleep, clock=lambda: 1000)
    self.assertEqual([x.args[0] for x in sleep.call_args_list], expected_delays)
    self.assertEqual(opener.open.call_count, len(expected_delays) + 1)
    self.assertTrue(all(call.args[0].get_header('Authorization') == 'Bearer fake-token' for call in opener.open.call_args_list))

  def error(self, code, headers):
    return HTTPError(API, code, 'test', headers, io.BytesIO())

  def test_one_fetch(self):
    self.check_fetch([], [])

  def test_429(self):
    self.check_fetch([self.error(429, {'Retry-After': '5'})], [5])

  def test_temporary_server_errors(self):
    for status in (502, 503, 504):
      with self.subTest(status=status):
        self.check_fetch([self.error(status, {}), self.error(status, {})], [2, 4])

  def test_temporary_retry_after(self):
    self.check_fetch([self.error(503, {'Retry-After': '8'})], [8])
    self.check_fetch([self.error(503, {'Retry-After': '121'})], [], False)

  def test_permanent_errors(self):
    for status in (400, 401, 404):
      with self.subTest(status=status):
        self.check_fetch([self.error(status, {})], [], False)

  def test_primary_limit(self):
    self.check_fetch([self.error(403, {'X-RateLimit-Remaining': '0', 'X-RateLimit-Reset': '1030'})], [30])

  def test_permanent_403(self):
    self.check_fetch([self.error(403, {})], [], False)

  def test_long_delay(self):
    self.check_fetch([self.error(429, {'Retry-After': '121'})], [], False)

  def test_retry_limit(self):
    self.check_fetch([self.error(429, {'Retry-After': '1'}) for _ in range(3)], [1, 1], False)


if __name__ == '__main__':
  unittest.main()
