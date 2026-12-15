"""Host-independent guard tests; no Flutter download or platform build."""
from pathlib import Path
import tempfile
import unittest
from unittest.mock import patch
import scaffold_platform


class ScaffoldTests(unittest.TestCase):
    def test_existing_directory_is_untouched(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            target = root / "apps/dashboard/web"
            target.mkdir(parents=True)
            marker = target / "index.html"
            marker.write_text("custom")
            with patch.object(scaffold_platform, "ROOT", root):
                with self.assertRaises(FileExistsError):
                    scaffold_platform.scaffold("apps/dashboard", "web")
            self.assertEqual(marker.read_text(), "custom")

    def test_missing_sdk_is_explicit(self):
        with tempfile.TemporaryDirectory() as directory:
            with patch.object(scaffold_platform, "ROOT", Path(directory)):
                with patch.object(scaffold_platform.shutil, "which", return_value=None):
                    with self.assertRaisesRegex(RuntimeError, "SDK not found"):
                        scaffold_platform.scaffold("apps/dashboard", "android")

    def test_only_platform_directory_is_copied(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            app = root / "apps/dashboard"
            app.mkdir(parents=True)
            (app / "pubspec.yaml").write_text("original")
            def generate(command, check):
                project = Path(command[-1])
                (project / "web").mkdir(parents=True)
                (project / "web/index.html").write_text("host")
                (project / "test").mkdir()
                (project / "test/widget_test.dart").write_text("default")
            with patch.object(scaffold_platform, "ROOT", root):
                with patch.object(scaffold_platform.shutil, "which", return_value="flutter"):
                    with patch.object(scaffold_platform.subprocess, "run", side_effect=generate):
                        scaffold_platform.scaffold("apps/dashboard", "web")
            self.assertEqual((app / "pubspec.yaml").read_text(), "original")
            self.assertEqual((app / "web/index.html").read_text(), "host")
            self.assertFalse((app / "test").exists())


if __name__ == "__main__":
    unittest.main()
