"""Check relative Markdown links and referenced local SVG syntax."""
from pathlib import Path
import re
import sys
import xml.etree.ElementTree as ET

root = Path(__file__).resolve().parents[1]
errors = []
for doc in root.rglob("*.md"):
    if ".git" in doc.parts:
        continue
    for target in re.findall(r"\]\(([^)\s]+)\)", doc.read_text(encoding="utf-8")):
        if "://" in target or target.startswith(("#", "mailto:")):
            continue
        path = (doc.parent / target.split("#", 1)[0]).resolve()
        if not path.exists():
            errors.append(f"{doc.relative_to(root)}: {target}")
for svg in (root / "assets").glob("*.svg"):
    try:
        ET.parse(svg)
    except ET.ParseError as error:
        errors.append(f"{svg.name}: {error}")
if errors:
    print("\n".join(errors), file=sys.stderr)
    sys.exit(1)
print("Local Markdown links and SVG XML: OK")
