import json
import tempfile
import unittest
from pathlib import Path

from launcher_snapshot import API, BASE, plan


class PlannerTests(unittest.TestCase):
  def setUp(self):
    self.tmp = tempfile.TemporaryDirectory()
    self.addCleanup(self.tmp.cleanup)
    self.root = Path(self.tmp.name)
    self.name = 'Launcher-Phantom_S024R.bin'
    self.manifest = {'version': '3.1.0', 'url': BASE + '3.1.0/' + self.name, 'hash': 'a'*64, 'checkver': {'url': API}, 'autoupdate': {'url': BASE + '$version/' + self.name, 'hash': {'url': API.replace('latest', 'tags/$version')}}}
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


if __name__ == '__main__':
  unittest.main()
