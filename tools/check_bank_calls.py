#!/usr/bin/env python3
"""Find calls and jumps to a label in another ROM bank that don't use farcall or bank1call.

They assemble without a warning, but run whatever is at that address in the current bank.
Build the ROM first, then:

    python3 tools/check_bank_calls.py

Code in the home bank is skipped, since it switches banks by itself.
"""
import glob
import os
import re
import sys

ROOT = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..")
# in the original game too, in code that is never used
KNOWN = {"engine/menus/unknown.asm"}

symbols = {}
for line in open(os.path.join(ROOT, "poketcg_quickstart.sym")):
    m = re.match(r"([0-9a-f]+):([0-9a-f]+) (\S+)", line)
    if m:
        symbols[m[3]] = (int(m[1], 16), int(m[2], 16))

wrong = 0
for path in sorted(glob.glob(ROOT + "/src/**/*.asm", recursive=True)):
    name = os.path.relpath(path, ROOT + "/src")
    if name in KNOWN:
        continue
    current = None
    for number, line in enumerate(open(path, encoding="utf-8"), 1):
        m = re.match(r"([A-Za-z_]\w*)::?", line)
        if m and m[1] in symbols:
            current = m[1]
        m = re.match(r"\s+(?:call|jp|jr)\s+(?:n?[zc]\s*,\s*)?([A-Za-z_]\w*(?:\.\w+)?)\s*(?:;.*)?$", line)
        if not (m and current and m[1] in symbols):
            continue
        bank, address = symbols[current]
        target_bank, target = symbols[m[1]]
        if address >= 0x4000 and 0x4000 <= target < 0x8000 and bank != target_bank:
            wrong += 1
            print(f"{name}:{number}: {current} (bank ${bank:02x}) -> {m[1]} (bank ${target_bank:02x})")

print(wrong, "calls or jumps to the wrong bank")
sys.exit(wrong != 0)
