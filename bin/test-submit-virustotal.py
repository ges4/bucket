#!/usr/bin/env python3
"""Offline tests for submit-virustotal.py; no external requests."""

import hashlib
import importlib.util
import io
import json
from pathlib import Path
import tempfile
import unittest
from unittest.mock import Mock, patch

SPEC = importlib.util.spec_from_file_location('vt_add', Path(__file__).with_name('submit-virustotal.py'))
add = importlib.util.module_from_spec(SPEC)
SPEC.loader.exec_module(add)
A = hashlib.sha256(b'hello').hexdigest()
B = 'b' * 64


class Tests(unittest.TestCase):
  def setUp(self):
    self.temp = tempfile.TemporaryDirectory()
    self.addCleanup(self.temp.cleanup)
    self.root = Path(self.temp.name)
    (self.root / 'bucket').mkdir()
    self.manifest = {'version': '1.0', 'architecture': {'64bit': {
      'url': 'https://example.com/a.zip#/renamed.zip_', 'hash': A}}}
    self.write()

  def write(self, index=None):
    (self.root / 'bucket' / 'Demo.json').write_text(json.dumps(self.manifest), encoding='utf-8')
    (self.root / 'SHA256SUMS').write_text(index if index is not None else
                                           f'{A}  Demo@1.0/64bit/a.zip\n', encoding='utf-8')

  def test_selection_and_fragment(self):
    row, = add.select(self.root, 'demo')
    self.assertEqual(row['download'], 'https://example.com/a.zip')
    self.assertEqual(row['sha256'], A)
    self.assertEqual(row['filename'], 'a.zip')

  def test_custom_payload_preview_and_submission_block(self):
    self.manifest = {
      'version': '1.0',
      'url': 'https://raw.githubusercontent.com/ges4/bucket/' + 'a' * 40 + '/LICENSE',
      'hash': A,
      '##': 'gesu-download-v1|curl-impersonate|firefox160|https://example.com/driver.zip|' + B + '|lookup-only',
    }
    self.write(f'{B}  Demo@1.0/driver.zip\n')
    row, = add.select(self.root, 'Demo')
    self.assertEqual(row['sha256'], B)
    self.assertTrue(row['lookup_only'])
    output = self.root / 'preview.json'
    result, = add.run([row], None, output)
    self.assertEqual(result['status'], 'PREVIEW')
    with self.assertRaises(ValueError):
      add.run([row], Mock(), output)
    with self.assertRaises(ValueError):
      add.download(row, self.root / 'payload.zip')
    self.write(f'{A}  Demo@1.0/LICENSE\n')
    with self.assertRaises(ValueError):
      add.select(self.root, 'Demo')

  def test_stale_index_and_no_wildcards(self):
    self.write(f'{B}  Demo@1.0/64bit/a.zip\n')
    for app in ('Demo', '*', '../Demo'):
      with self.subTest(app=app), self.assertRaises(ValueError):
        add.select(self.root, app)

  def test_non_sha256_and_http_rejected(self):
    node = self.manifest['architecture']['64bit']
    node['hash'] = 'sha1:' + 'a' * 40
    self.write()
    with self.assertRaises(ValueError):
      add.select(self.root, 'Demo')
    node.update(hash=A, url='http://example.com/a.zip')
    self.write()
    with self.assertRaises(ValueError):
      add.select(self.root, 'Demo')

  def test_selection_limit_and_exact_hash(self):
    node = self.manifest['architecture']['64bit']
    node.update(url=['https://example.com/a.zip', 'https://example.com/b.zip'], hash=[A, B])
    self.write(f'{A}  Demo@1.0/64bit/a.zip\n{B}  Demo@1.0/64bit/b.zip\n')
    with self.assertRaises(ValueError):
      add.select(self.root, 'Demo')
    self.assertEqual(len(add.select(self.root, 'Demo', max_files=2)), 2)
    self.assertEqual(add.select(self.root, 'Demo', B)[0]['sha256'], B)

  def test_download_verifies_before_upload(self):
    row, = add.select(self.root, 'Demo')
    response = io.BytesIO(b'hello')
    response.headers = {}
    opener = Mock()
    opener.open.return_value = response
    self.assertEqual(add.download(row, self.root / 'sample', opener), 5)
    request = opener.open.call_args.args[0]
    self.assertIsNone(request.get_header('X-apikey'))
    response = io.BytesIO(b'wrong')
    response.headers = {}
    opener.open.return_value = response
    with self.assertRaises(ValueError):
      add.download(row, self.root / 'wrong', opener)

  def test_upload_host_and_multipart(self):
    for url in ('http://www.virustotal.com/upload', 'https://evil.example/upload',
                'https://www.virustotal.com@evil.example/upload'):
      with self.assertRaises(ValueError):
        add.upload_url(url)
    path = self.root / 'sample'
    path.write_bytes(b'hello')
    body, length = add.multipart(path, 'a.zip', 'boundary')
    raw = b''.join(body)
    self.assertEqual(length, len(raw))
    self.assertIn(b'\r\nhello\r\n', raw)

  def test_preview_and_existing_report_never_download(self):
    rows = add.select(self.root, 'Demo')
    fetch = Mock()
    output = self.root / 'results.json'
    self.assertEqual(add.run(rows, None, output, fetch=fetch)[0]['status'], 'PREVIEW')
    session = Mock()
    session.lookup.return_value = {'status': 'DETECTED'}
    result = add.run(rows, session, output, fetch=fetch)[0]
    self.assertEqual(result['status'], 'EXISTING_REPORT')
    self.assertEqual(result['lookup_status'], 'DETECTED')
    fetch.assert_not_called()
    self.assertNotIn('download', result)

  def test_failed_lookup_and_bad_download_do_not_submit(self):
    rows = add.select(self.root, 'Demo')
    session = Mock()
    fetch = Mock(side_effect=ValueError('bad hash'))
    output = self.root / 'results.json'
    with patch.object(add, 'submit') as submit:
      session.lookup.return_value = {'status': 'ERROR'}
      self.assertEqual(add.run(rows, session, output, fetch=fetch)[0]['status'], 'ERROR')
      fetch.assert_not_called()
      session.lookup.return_value = {'status': 'NO_REPORT'}
      self.assertEqual(add.run(rows, session, output, fetch=fetch)[0]['status'], 'ERROR')
      submit.assert_not_called()

  def test_large_upload_url_and_uncertain_submission(self):
    path = self.root / 'sample'
    path.write_bytes(b'hello')
    row, = add.select(self.root, 'Demo')
    session = Mock()
    session.budget.remaining = 3
    session.json_request.side_effect = [
      {'data': 'https://www.virustotal.com/_ah/upload/one'},
      {'data': {'type': 'analysis', 'id': 'id-1'}}]
    before = Mock()
    self.assertEqual(add.submit(session, row, path, add.LARGE_SIZE, before), 'id-1')
    before.assert_called_once()
    self.assertEqual(session.json_request.call_count, 2)
    session.lookup.return_value = {'status': 'NO_REPORT'}
    session.json_request.side_effect = TimeoutError()
    output = self.root / 'results.json'

    def fetch(_, path):
      path.write_bytes(b'hello')
      return 5

    result = add.run([row], session, output, fetch=fetch)[0]
    self.assertEqual(result['status'], 'SUBMISSION_UNCERTAIN')
    self.assertNotIn('analysis_id', result)

  def test_quota_fail_closed(self):
    session = Mock()
    session.budget.remaining = 1
    row, = add.select(self.root, 'Demo')
    with self.assertRaises(ValueError):
      add.submit(session, row, self.root / 'missing', add.LARGE_SIZE, Mock())
    session.json_request.assert_not_called()


if __name__ == '__main__':
  unittest.main()
