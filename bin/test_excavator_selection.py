"""Offline selection and re-hash tests using a disposable Git worktree."""
import json
import os
import shutil
import subprocess
import tempfile
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]


@unittest.skipUnless(shutil.which('pwsh'), 'PowerShell is required')
class Selection(unittest.TestCase):
  def setUp(self):
    tmp = tempfile.TemporaryDirectory()
    self.addCleanup(tmp.cleanup)
    self.root = Path(tmp.name)
    for path in ('bin/Watch-Tiers.ps1', 'bin/Invoke-ExcavatorStage.ps1',
                 'bin/Test-Hashes.ps1', 'scripts/common/Custom-Download.ps1'):
      (self.root / path).parent.mkdir(parents=True, exist_ok=True)
      shutil.copy(ROOT / path, self.root / path)
    self.bucket = self.root / 'bucket'
    self.bucket.mkdir()
    for name in ('Fast', 'Old', 'Obsolete', 'Alias', 'Launcher-Test'):
      data = {'version': '1'}
      if name != 'Alias':
        data.update(checkver='github', autoupdate={'url': 'https://example.org/$version'})
      if name == 'Fast':
        data['autoupdate']['hash'] = {'url': '$url.sha256'}
      (self.bucket / (name + '.json')).write_text(json.dumps(data))
    (self.root / 'update-tiers.json').write_text(json.dumps({
      'keepInExcavator': ['Fast'], 'eol': {'Obsolete': '2020-01-01'}}))
    self.call('git', 'init', '-q')
    self.call('git', 'add', '.')
    self.call('git', '-c', 'user.name=Test', '-c', 'user.email=test@example.org',
              'commit', '-qm', 'Fixture', GIT_COMMITTER_DATE='2020-01-01T00:00:00Z')

  def call(self, *args, ok=True, **env):
    result = subprocess.run(args, cwd=self.root, env={**os.environ, **env},
                            text=True, capture_output=True, check=False)
    self.assertEqual(result.returncode == 0, ok, result.stdout + result.stderr)
    return result.stdout.strip()

  def select(self, app, tier='Frequent', ok=True):
    self.call('pwsh', '-NoProfile', '-File', 'bin/Watch-Tiers.ps1', '-Hide',
              '-Tier', tier, EXCAVATOR_APP=app, ok=ok)
    self.assertEqual(self.call('git', 'status', '--porcelain'), '')
    return {p.stem for p in self.bucket.glob('*.json')}

  def test_default_tiers(self):
    self.assertEqual(self.select('*'), {'Fast'})
    self.call('git', 'sparse-checkout', 'disable')
    self.assertEqual(self.select('*', 'Daily'), {'Old', 'Alias', 'Launcher-Test'})

  def test_cross_tier(self):
    self.assertEqual(self.select('old'), {'Old'})

  def test_invalid_selection(self):
    for app in ('Fast,missing', 'Obsolete', 'Fast,', 'Fast,*', '  ', 'Nothing*'):
      with self.subTest(app=app):
        self.assertEqual(len(self.select(app, ok=False)), 5)

  def test_force(self):
    self.assertEqual(self.select('Fa*, fast, O*, Alias, Launcher-*'),
                     {'Fast', 'Old', 'Alias', 'Launcher-Test'})
    output = self.root / 'env'
    for force, expected in [('false', {'Fast'}), ('true', {'Fast', 'Old'})]:
      output.write_text('')
      self.call('pwsh', '-NoProfile', '-File', 'bin/Invoke-ExcavatorStage.ps1',
                'Prepare', FORCE=force, GITHUB_ENV=str(output))
      key, names = output.read_text(encoding='utf-8-sig').strip().split('=')
      self.assertEqual(key, 'SPECIAL_SNOWFLAKES')
      self.assertEqual(set(names.split(',')), expected)


if __name__ == '__main__':
  unittest.main()
