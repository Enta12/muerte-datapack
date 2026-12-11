#!/usr/bin/env python3
"""Static checks for the datapack. Exit code 1 on any error."""
import json
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
errors = []


def err(path, msg, line=None):
    loc = f"{path.relative_to(ROOT)}" + (f":{line}" if line else "")
    errors.append(f"{loc}: {msg}")
    print(f"::error file={path.relative_to(ROOT)}{',line=' + str(line) if line else ''}::{msg}")


# --- pack.mcmeta ---
mcmeta = ROOT / "pack.mcmeta"
if not mcmeta.is_file():
    errors.append("pack.mcmeta: missing")
    print("::error::pack.mcmeta is missing")
else:
    try:
        pack = json.loads(mcmeta.read_text(encoding="utf-8")).get("pack", {})
        if not isinstance(pack.get("pack_format"), int):
            err(mcmeta, "pack.pack_format must be an integer")
        if "description" not in pack:
            err(mcmeta, "pack.description is missing")
        mn, mx = pack.get("min_format"), pack.get("max_format")
        if (mn is None) != (mx is None):
            err(mcmeta, "min_format and max_format must be set together")
    except json.JSONDecodeError as e:
        err(mcmeta, f"invalid JSON: {e}")

# --- JSON files ---
for p in sorted((ROOT / "data").rglob("*.json")):
    try:
        json.loads(p.read_text(encoding="utf-8"))
    except json.JSONDecodeError as e:
        err(p, f"invalid JSON: {e}")

# --- functions ---
functions = set()
for p in (ROOT / "data").rglob("*.mcfunction"):
    parts = p.relative_to(ROOT / "data").parts
    if len(parts) >= 3 and parts[1] == "function":
        functions.add(f"{parts[0]}:{'/'.join(parts[2:])[:-len('.mcfunction')]}")
namespaces = {f.split(":")[0] for f in functions}

own_item_tags = {p.stem for p in (ROOT / "data").rglob("tags/item/*.json")}
own_block_tags = {p.stem for p in (ROOT / "data").rglob("tags/block/*.json")}
# Vanilla tags known to be missing on the target server version (log: "Unknown item tag").
BAD_VANILLA_TAGS = {"minecraft:music_discs"}

ref_re = re.compile(r"\b(?:function|schedule function)\s+([a-z0-9_.-]+:[a-z0-9_./-]+)")
for p in sorted((ROOT / "data").rglob("*.mcfunction")):
    raw = p.read_bytes()
    if b"\r" in raw:
        err(p, "CRLF line endings; use LF")
    text = raw.decode("utf-8")
    if not text.strip():
        err(p, "empty function file")
    for n, line in enumerate(text.split("\n"), 1):
        if line.startswith("\t") or (line != line.lstrip() and line.strip()):
            err(p, "leading whitespace in command", n)
        if line.endswith((" ", "\t")):
            err(p, "trailing whitespace", n)
        if not line.startswith("#"):
            if re.search(r"\bmatches\s+-?\d*\.{0,2}-?\d*,", line):
                err(p, "score range 'matches a,b' is invalid; use 'a..b' or separate commands", n)
            if re.search(r"\[[a-z_:]+~\[", line):
                err(p, "component predicate '~[...]' is a list; expected a map, e.g. ~{...}", n)
            for tm in re.finditer(r"(?<![\w\"'])#([a-z0-9_.-]+):([a-z0-9_./-]+)", line):
                ns, name = tm.groups()
                if ns == "muerte" and name not in own_item_tags and name not in own_block_tags:
                    err(p, f"unknown pack tag #{ns}:{name}", n)
                if f"{ns}:{name}" in BAD_VANILLA_TAGS:
                    err(p, f"#{ns}:{name} does not exist in current Minecraft", n)
        for m in ref_re.finditer(line):
            ref = m.group(1)
            ns = ref.split(":")[0]
            # Only verify namespaces this pack owns; others (e.g. coins) are external dependencies.
            if ns in namespaces and ref not in functions and "$(" not in ref and not line[m.end(1):].startswith("$("):
                err(p, f"calls missing function {ref}", n)

# --- function tags ---
for p in sorted((ROOT / "data").rglob("tags/function/*.json")):
    try:
        values = json.loads(p.read_text(encoding="utf-8")).get("values", [])
    except json.JSONDecodeError:
        continue
    for v in values:
        v = v["id"] if isinstance(v, dict) else v
        if v.startswith("#"):
            continue
        ns = v.split(":")[0]
        if ns in namespaces and v not in functions:
            err(p, f"tag references missing function {v}")

if errors:
    print(f"\n{len(errors)} problem(s) found")
    sys.exit(1)
print(f"OK: {len(functions)} functions checked")
