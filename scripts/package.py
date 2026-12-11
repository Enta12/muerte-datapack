#!/usr/bin/env python3
"""Build the installable datapack zip (pack.mcmeta + data/ at the zip root)."""
import argparse
import zipfile
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
ap = argparse.ArgumentParser()
ap.add_argument("--out", required=True)
out = Path(ap.parse_args().out)
out.parent.mkdir(parents=True, exist_ok=True)

files = [ROOT / "pack.mcmeta", *sorted(p for p in (ROOT / "data").rglob("*") if p.is_file())]
with zipfile.ZipFile(out, "w", zipfile.ZIP_DEFLATED) as z:
    for f in files:
        info = zipfile.ZipInfo(f.relative_to(ROOT).as_posix(), date_time=(1980, 1, 1, 0, 0, 0))
        info.compress_type = zipfile.ZIP_DEFLATED
        z.writestr(info, f.read_bytes())
print(f"{out}: {len(files)} files")
