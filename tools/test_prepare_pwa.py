import tempfile
import unittest
from pathlib import Path
from prepare_pwa import prepare


class PwaTests(unittest.TestCase):
    def test_inventory_is_deterministic_and_excludes_workers_and_maps(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            for name in ("index.html", "flutter_bootstrap.js", "main.dart.js",
                         "manifest.webmanifest", "cryo-sw.js",
                         "flutter_service_worker.js", "main.dart.js.map"):
                (root / name).write_text(name, encoding="utf-8")
            (root / "assets").mkdir()
            (root / "assets/font x.woff2").write_bytes(b"font")
            first = prepare(root)
            self.assertEqual(first, prepare(root))
            self.assertIn("assets/font%20x.woff2", first["files"])
            for name in ("pwa-assets.js", "cryo-sw.js",
                         "flutter_service_worker.js", "main.dart.js.map"):
                self.assertNotIn(name, first["files"])
            (root / "main.dart.js").write_text("new build", encoding="utf-8")
            self.assertNotEqual(first["id"], prepare(root)["id"])

    def test_missing_build_fails_closed(self):
        with tempfile.TemporaryDirectory() as directory:
            with self.assertRaises(ValueError):
                prepare(directory)
