#!/usr/bin/env python3
"""Offline tests; no GitHub API calls."""

import importlib.util
import io
import json
import tempfile
import unittest
from pathlib import Path
from unittest.mock import Mock
from urllib.error import HTTPError, URLError

spec = importlib.util.spec_from_file_location('archives', Path(__file__).with_name('check-upstream-archives.py'))
archives = importlib.util.module_from_spec(spec)
spec.loader.exec_module(archives)


class ArchiveTests(unittest.TestCase):
  def test_repository_urls(self):
    for url in ('https://github.com/Claration/Impactor',
                'https://github.com/claration/impactor/releases/tag/v2.7.3',
                'https://api.github.com/repos/claration/impactor/releases/latest',
                'https://raw.githubusercontent.com/claration/impactor/main/file',
                'https://codeload.github.com/claration/impactor/zip/refs/tags/v2.7.3'):
      self.assertEqual(archives.repository(url), 'claration/impactor')
    for url in ('https://github.com/topics/python', 'https://github.com/owner',
                'https://github.com.evil.test/owner/repo', 'https://github.com/owner/..',
                'https://github.com@evil.test/owner/repo', 'https://api.github.com/users/foo', None):
      self.assertIsNone(archives.repository(url))

  def test_explicit_upstream_precedes_download_mirror(self):
    manifest = {'homepage': 'https://example.com',
                'checkver': {'github': 'https://github.com/Owner/Project'},
                'architecture': {'64bit': {'url': 'https://github.com/mirror/archive/releases/download/v1/a.zip'}}}
    self.assertEqual(archives.sources(manifest), {'owner/project': {'checkver.github'}})

  def test_download_fallback_and_alias(self):
    manifest = {'homepage': 'https://example.com', 'architecture': {'64bit': {'url': [
      'https://github.com/Owner/Repo/releases/download/v1/a.exe',
      'https://github.com/owner/repo/releases/download/v1/b.exe']}}}
    self.assertEqual(archives.sources(manifest), {'owner/repo': {'architecture.64bit.url'}})
    alias = {'homepage': 'https://github.com/ges4/bucket/blob/HEAD/docs/packages/python.md',
             'url': 'https://raw.githubusercontent.com/ges4/bucket/abc/LICENSE', 'depends': 'gesu/Python-3'}
    self.assertEqual(archives.sources(alias), {})

  def test_lookup_without_token_never_contacts_api(self):
    opener = Mock()
    self.assertEqual(archives.lookup('owner/repo', '', opener), ('unknown', 'GitHub API authentication is required', True))
    opener.open.assert_not_called()

  def test_lookup_boolean_and_errors(self):
    opener = Mock()
    for value, expected in ((True, 'archived'), (False, 'not_archived'), ('true', 'unknown'), (None, 'unknown')):
      opener.open.side_effect = lambda *a, value=value, **k: io.BytesIO(json.dumps({'archived': value}).encode())
      self.assertEqual(archives.lookup('owner/repo', 'fake-token', opener)[0], expected)
    for code, headers, stop in ((404, {}, False), (500, {}, False), (401, {}, True),
                                (429, {}, True), (403, {'X-RateLimit-Remaining': '0'}, True)):
      opener.open.side_effect = HTTPError('https://api.github.com/repos/owner/repo', code, '', headers, None)
      self.assertEqual(archives.lookup('owner/repo', 'fake-token', opener), ('unknown', f'HTTP {code}', stop))
    opener.open.side_effect = URLError('offline')
    self.assertEqual(archives.lookup('owner/repo', 'fake-token', opener)[0], 'unknown')

  def test_scan_deduplicates_and_acknowledges_per_package(self):
    with tempfile.TemporaryDirectory() as temp:
      root = Path(temp)
      (root / 'bin').mkdir()
      (root / 'bucket').mkdir()
      (root / 'deprecated').mkdir()
      (root / 'bin/upstream-archive-acknowledged.json').write_text('{"Impactor": ["claration/impactor"]}')
      manifest = json.dumps({'homepage': 'https://github.com/claration/impactor',
                             'checkver': {'github': 'https://github.com/claration/impactor'}})
      for app in ('Impactor', 'Another'):
        (root / 'bucket' / f'{app}.json').write_text(manifest)
      (root / 'bucket/Alias.json').write_text('{"homepage": "https://github.com/ges4/bucket"}')
      (root / 'deprecated/Old.json').write_text(manifest)
      query = Mock(return_value=('archived', '', False))
      report = archives.scan(root, '*', query)
      query.assert_called_once_with('claration/impactor')
      self.assertEqual(report['selected_manifests'], 3)
      self.assertEqual(report['without_github_source'], ['Alias'])
      self.assertEqual([p['acknowledged'] for p in report['repositories'][0]['packages']], [False, True])
      self.assertTrue(archives.summarize(report)[1])
      report = archives.scan(root, 'imp*', query)
      self.assertFalse(archives.summarize(report)[1])
      query.return_value = ('not_archived', '', False)
      self.assertTrue(archives.summarize(archives.scan(root, 'Impactor', query))[1])
      query.return_value = ('unknown', 'HTTP 404', False)
      self.assertTrue(archives.summarize(archives.scan(root, 'Impactor', query))[1])
      with self.assertRaises(ValueError):
        archives.scan(root, 'missing', query)

  def test_rate_limit_marks_remaining_unknown(self):
    with tempfile.TemporaryDirectory() as temp:
      root = Path(temp)
      (root / 'bin').mkdir()
      (root / 'bucket').mkdir()
      (root / 'bin/upstream-archive-acknowledged.json').write_text('{}')
      for app in ('A', 'B'):
        (root / 'bucket' / f'{app}.json').write_text(json.dumps({'homepage': f'https://github.com/owner/{app}'}))
      query = Mock(return_value=('unknown', 'HTTP 429', True))
      report = archives.scan(root, '*', query)
      self.assertEqual(query.call_count, 1)
      self.assertEqual([r['status'] for r in report['repositories']], ['unknown', 'unknown'])
      self.assertTrue(archives.summarize(report)[1])


if __name__ == '__main__':
  unittest.main()
