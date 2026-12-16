"""Emit a deterministic inventory of same-origin static Flutter build assets."""
import argparse
import hashlib
import json
from pathlib import Path
from urllib.parse import quote

EXCLUDED = {"cryo-sw.js", "pwa-assets.js", "flutter_service_worker.js"}


def prepare(root):
    root = Path(root)
    required = ("index.html", "flutter_bootstrap.js", "main.dart.js",
                "manifest.webmanifest", "cryo-sw.js")
    for name in required:
        if not (root / name).is_file():
            raise ValueError(f"Missing build artifact: {name}")
    digest = hashlib.sha256()
    files = []
    for path in sorted(root.rglob("*")):
        if path.is_symlink():
            raise ValueError(f"Unexpected symlink: {path}")
        if not path.is_file():
            continue
        rel = path.relative_to(root).as_posix()
        if rel in EXCLUDED or path.suffix == ".map":
            continue
        files.append(quote(rel, safe="/"))
        digest.update(rel.encode("utf-8") + b"\0")
        digest.update(hashlib.sha256(path.read_bytes()).digest())
    digest.update((root / "cryo-sw.js").read_bytes())
    payload = {"id": digest.hexdigest(), "files": files}
    (root / "pwa-assets.js").write_text(
        "const CRYO_BUILD = " + json.dumps(payload, sort_keys=True) + ";\n",
        encoding="utf-8",
    )
    return payload


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("build_dir")
    print(json.dumps(prepare(parser.parse_args().build_dir)))
