"""Generate only a missing platform directory, never default app or test files."""
import argparse
from pathlib import Path
import shutil
import subprocess
import tempfile

ROOT = Path(__file__).resolve().parents[1]
APPS = {"apps/dashboard": "cryo_dashboard", "apps/flame_demo": "cryo_flame_demo"}
PLATFORMS = ("android", "ios", "linux", "macos", "windows", "web")


def scaffold(app, platform):
    destination = ROOT / app / platform
    if destination.exists() or destination.is_symlink():
        raise FileExistsError(f"Refusing to overwrite {destination}")
    flutter = shutil.which("flutter")
    if not flutter:
        raise RuntimeError("Flutter SDK not found on PATH")
    with tempfile.TemporaryDirectory(prefix="cryo-scaffold-") as directory:
        project = Path(directory) / "generated"
        subprocess.run(
            [flutter, "create", "--no-pub", "--org", "it.cryopg",
             "--project-name", APPS[app], f"--platforms={platform}", str(project)],
            check=True,
        )
        source = project / platform
        if not source.is_dir():
            raise RuntimeError(f"Flutter did not generate {platform}")
        shutil.copytree(source, destination)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("app", choices=APPS)
    parser.add_argument("platform", choices=PLATFORMS)
    args = parser.parse_args()
    scaffold(args.app, args.platform)
