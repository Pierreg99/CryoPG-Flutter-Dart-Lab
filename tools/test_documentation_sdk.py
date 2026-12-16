import copy
from pathlib import Path
import tempfile
import unittest
from tools.documentation_sdk import audit, generate, order_gates, pairs, validate, SVG


def fixture():
    return {'schema_version': 2, 'repository': 'owner/lab', 'snapshot_commit': 'a'*40,
            'phase_total': 20, 'phase_counts': None, 'primary_evidence': 'ci',
            'evidence': [{'id': 'ci', 'label': 'Source CI', 'commit': 'b'*40,
                          'state': 'REMOTE_VERIFIED', 'url': 'https://github.com/owner/lab/actions/runs/12',
                          'passed': 10, 'failed': 0, 'unit': 'jobs'}],
            'gates': [{'id': 'review', 'label': 'Review', 'requires': ['test']},
                      {'id': 'test', 'label': 'Test', 'requires': []}]}


class DocumentationTest(unittest.TestCase):
    def test_deterministic_outputs(self):
        paths = ['tools/b.py', 'tools/a.py']
        self.assertEqual(generate(fixture(), paths), generate(fixture(), paths[::-1]))
        self.assertIn('10/10 jobs', generate(fixture(), paths)[SVG])

    def test_cycle_and_missing_dependency(self):
        for deps in [['review'], ['missing']]:
            value = fixture()
            value['gates'][1]['requires'] = deps
            with self.assertRaises(ValueError):
                order_gates(value['gates'])

    def test_duplicate_keys(self):
        with self.assertRaises(ValueError):
            pairs([('id', 1), ('id', 2)])

    def test_counts_and_receipt_rejected(self):
        for key, value in [('passed', True), ('failed', 1), ('url', 'https://example.com')]:
            data = fixture()
            data['evidence'][0][key] = value
            with self.assertRaises(ValueError):
                validate(data)
        data = fixture()
        data['phase_counts'] = {'local_scope': 1, 'prototype': 1, 'open': 1, 'pass': 0}
        with self.assertRaises(ValueError):
            validate(data)

    def test_failed_evidence_is_not_green(self):
        data = fixture()
        data['evidence'][0].update(state='FAILED', passed=None, failed=None)
        svg = generate(data, [])[SVG]
        self.assertIn('FAILED | No complete count', svg)
        self.assertNotIn('#79E2C4', svg)

    def test_links_and_svg(self):
        with tempfile.TemporaryDirectory() as temp:
            root = Path(temp)
            (root / SVG).parent.mkdir(parents=True)
            (root / SVG).write_text(generate(fixture(), [])[SVG])
            (root / 'README.md').write_text('[status](' + SVG + ')')
            paths = ['README.md', SVG]
            audit(root, paths, ['README.md'])
            (root / 'README.md').write_text('[missing](missing.md)')
            with self.assertRaises(ValueError):
                audit(root, paths, ['README.md'])
            (root / 'README.md').write_text('ok')
            (root / SVG).write_text('<svg xmlns="http://www.w3.org/2000/svg"><script/></svg>')
            with self.assertRaises(ValueError):
                audit(root, paths, ['README.md'])
