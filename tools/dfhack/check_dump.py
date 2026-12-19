#!/usr/bin/env python3
"""Validate OSDF-DUMP output from the DFHack staged-experiment dumpers.

Usage: check_dump.py <dump-file> [more files...]

Each file may contain dfhack-run output (ANSI escapes and all) with
one or more `OSDF-DUMP {json}` blocks. Every block must parse and
carry the fields its dumper promises; a missing field means a
structure field name has drifted and the dump must not be cited as
ground truth. Exit 0 = all blocks valid, 1 = failure.

Note: DF names come back in CP437 bytes, not UTF-8, so files are
read as latin-1. Decode names through CP437 if you need the glyphs.
Written for OSDF (MIT).
"""

import json
import re
import sys

WORLD_FIELDS = {"tick", "year", "paused", "active_units", "all_units",
                "items", "jobs", "map", "weather", "flows",
                "announcements"}
UNIT_FIELDS = {"tick", "year", "id", "race", "caste", "pos", "name",
               "profession", "stress_level", "stress_drain",
               "stress_boost", "facets", "values", "needs",
               "emotions", "blood", "counters"}
TILE_FIELDS = {"tick", "year", "pos", "block_pos", "tiletype",
               "tiletype_caption", "flow_size", "temperature_1",
               "temperature_2"}


def blocks(text):
    text = re.sub(r"\x1b\[[0-9;]*m", "", text)
    parts = text.split("OSDF-DUMP ")[1:]
    out = []
    for part in parts:
        # JSON object ends at the last closing brace of the block.
        end = part.rfind("}")
        out.append(json.loads(part[:end + 1]))
    return out


def kind_of(d):
    if "tiletype" in d:
        return "tile", TILE_FIELDS
    if "active_units" in d:
        return "world", WORLD_FIELDS
    return "unit", UNIT_FIELDS


def main(argv):
    if len(argv) < 2:
        print(__doc__)
        return 1
    failures = 0
    for path in argv[1:]:
        text = open(path, encoding="latin-1").read()
        try:
            dumps = blocks(text)
        except Exception as exc:  # parse failure is a hard failure
            print(f"FAIL {path}: unparseable dump: {exc}")
            failures += 1
            continue
        if not dumps:
            print(f"FAIL {path}: no OSDF-DUMP block found")
            failures += 1
            continue
        for d in dumps:
            kind, required = kind_of(d)
            missing = sorted(required - set(d))
            if missing:
                print(f"FAIL {path}: {kind} dump missing {missing}")
                failures += 1
            else:
                print(f"OK {path}: {kind} dump tick={d['tick']} "
                      f"year={d['year']} fields={len(d)}")
    return 1 if failures else 0


if __name__ == "__main__":
    raise SystemExit(main(sys.argv))
