#!/usr/bin/env python3
"""Convert 1-byte card ID code to 2-byte card IDs, and report what is left.

usage: python3 tools/convert_card_ids.py [--check] [src folder]

It rewrites the patterns that make up most of the card ID code, and is safe to run again:
code that is already converted is left alone. Run it on a branch that still has 1-byte
card ID code (for example after merging one), then fix what it lists by hand.

  ld a, e / cp CARD ...                    -> cp16 CARD ...
  ld a, CARD / call <routine>              -> ld de, CARD / call <routine>
  ld a, MUK / call CountPokemonWith...     -> call IsToxicGasActive
  db CARD in the lists of the deck AIs     -> dw CARD (and dw NULL at the end)
  dw XCard in CardPointers                 -> card_pointer XCard
  db CARD in the data of a card            -> dw CARD

--check changes nothing. It lists every card constant that is still used as a single byte,
and exits with an error if there are any.
"""
import glob
import os
import re
import sys

# routines that took a card ID in a, and now take it in de
A_TO_DE = """
LookForCardIDInHandList_Bank5 LookForCardIDInHandList_Bank8 LookForCardIDInHandAndPlayArea
LookForCardIDInHand LookForCardIDInPlayArea_Bank5 LookForCardIDInPlayArea_Bank8
CheckIfHasCardIDInHand CheckForBenchIDAtHalfHPAndCanUseSecondAttack
RaiseAIScoreToAllMatchingIDsInBench CountPokemonWithActivePkmnPowerInBothPlayAreas
CountTurnDuelistPokemonWithActivePkmnPower AddBoosterEnergyToDrawnEnergies
GetCardCountInCollection GetCardCountInCollectionAndDecks AddCardToCollection
RemoveCardFromCollection AddCardToCollectionAndUpdateAlbumProgress
""".split()
# routines that took a card ID in e, and now take it in de
E_TO_DE = """
LookForCardIDInLocation_Bank5 LookForCardIDInLocation_Bank8 RemoveCardIDInList
GetCardName GetCardType LoadCardDataToBuffer1_FromCardID LoadCardDataToBuffer2_FromCardID
""".split()
# routines that took two card IDs: a is now de, and the second one is now bc
PAIRS = {
    "LookForCardIDInDeck_GivenCardIDInHand": "b",
    "LookForCardIDInDeck_GivenCardIDInHandAndPlayArea": "b",
    "LookForCardIDToTradeWithDifferentHandCard": "e",
}
TOXIC_GAS = "CountPokemonWithActivePkmnPowerInBothPlayAreas"


def code_of(line):
    return line.split(";")[0].strip()


def card_names(src):
    text = open(os.path.join(src, "constants/card_constants.asm")).read()
    names = re.findall(r"^\tconst (\w+)", text, re.M)
    return set(names) | {"FIRST_POKEMON_EX", "LAST_POKEMON_EX"}


def asm_files(src):
    for f in sorted(glob.glob(os.path.join(src, "**/*.asm"), recursive=True)):
        rel = os.path.relpath(f, src).replace(os.sep, "/")
        if rel.split("/")[0] in ("engine", "home", "scripts", "data"):
            yield f, rel


def convert_calls(lines, cards):
    """ld a, CARD / call Routine -> ld de, CARD / call Routine"""
    out = list(lines)
    for i, line in enumerate(lines):
        m = re.match(r"(?:far|bank1)?call (?:nz, |z, |nc, |c, )?(\w+)$", code_of(line))
        if not m:
            continue
        fn = m[1]
        if fn in PAIRS:
            regs = {"a": "de", PAIRS[fn]: "bc"}
        elif fn in A_TO_DE:
            regs = {"a": "de"}
        elif fn in E_TO_DE:
            regs = {"e": "de"}
        else:
            continue
        for j in range(i - 1, max(-1, i - 5), -1):
            c = code_of(lines[j])
            if not c:
                continue
            ld = re.match(r"ld (\w), (\w+)$", c)
            if not ld:
                break
            if ld[1] in regs and ld[2] in cards:
                if fn == TOXIC_GAS and ld[2] == "MUK" and j == i - 1:
                    out[j] = None
                    out[i] = re.sub(fn, "IsToxicGasActive", line)
                else:
                    out[j] = lines[j].replace(f"ld {ld[1]}, ", f"ld {regs[ld[1]]}, ", 1)
                del regs[ld[1]]
                if not regs:
                    break
    return [l for l in out if l is not None]


def convert_compares(lines, cards):
    """ld a, e / cp CARD / jr z, .x / cp CARD2 ... -> cp16 CARD / jr z, .x / cp16 CARD2 ..."""
    out = list(lines)
    i = 0
    while i < len(lines):
        if code_of(lines[i]) != "ld a, e":
            i += 1
            continue
        found = []
        pop = None
        for j in range(i + 1, len(lines)):
            c = code_of(lines[j])
            m = re.match(r"cp (\w+)$", c)
            if m and m[1] in cards:
                found.append(j)
            elif c == "pop de" and not found and pop is None:
                pop = j
            elif pop is not None and found:
                break  # only the first compare can see the ID, de is restored after it
            elif c in ("", "pop hl", "pop bc", "ret", "ret z", "ret nz") or c.endswith(":") or c.startswith("."):
                continue
            elif re.match(r"j[rp] (z|nz|c|nc), ", c) or re.match(r"call z, ", c):
                continue
            else:
                break
        if found:
            out[i] = None
            for j in found:
                out[j] = lines[j].replace("cp ", "cp16 ", 1)
            if pop is not None:
                # popping de keeps the flags, so do it after the compare
                out[found[0]] += "\n" + lines[pop]
                out[pop] = None
        i += 1
    return [l for l in out if l is not None]


def convert_lists(rel, lines, cards):
    if not rel.startswith("engine/duel/ai/decks/"):
        return lines
    out = []
    for line in lines:
        m = re.match(r"db (\w+|\$00)$", code_of(line))
        if m and m[1] in cards:
            line = line.replace("db ", "dw ", 1)
        elif m and m[1] == "$00":
            line = line.replace("db $00", "dw NULL", 1)
        out.append(line)
    return out


def convert_card_data(rel, lines, cards):
    if rel != "data/cards.asm":
        return lines
    out = []
    for line in lines:
        c = code_of(line)
        m = re.match(r"db (\w+)$", c)
        if m and m[1] in cards:
            line = line.replace("db ", "dw ", 1)
        elif re.match(r"dw \w+Card$", c):
            line = line.replace("dw ", "card_pointer ", 1)
        out.append(line)
    return out


def leftovers(rel, lines, cards):
    """card constants that are still used as one byte"""
    word = re.compile(r"\b[A-Z][A-Z0-9_]+\b")
    for n, line in enumerate(lines, 1):
        c = code_of(line)
        if not any(w in cards for w in word.findall(c)):
            continue
        if "1-byte ID ok" in line:
            continue
        op = c.split()[0]
        if op in ("db", "cp", "lb", "sub", "add", "and") or re.match(r"ld [abcdehl], ", c):
            if re.search(r"\b(HIGH|LOW)\(", c):
                continue
            yield f"{rel}:{n}: {c}"


def main():
    args = [a for a in sys.argv[1:] if a != "--check"]
    check = "--check" in sys.argv
    src = args[0] if args else os.path.join(os.path.dirname(os.path.abspath(__file__)), "../src")
    cards = card_names(src)
    left = []
    changed = 0
    for path, rel in asm_files(src):
        text = open(path).read()
        lines = text.split("\n")
        if not check:
            lines = convert_calls(lines, cards)
            lines = "\n".join(convert_compares(lines, cards)).split("\n")
            lines = convert_lists(rel, lines, cards)
            lines = convert_card_data(rel, lines, cards)
            new = "\n".join(lines)
            if new != text:
                open(path, "w").write(new)
                changed += 1
        left += leftovers(rel, lines, cards)
    if not check:
        print(f"{changed} files changed")
    for l in left:
        print(l)
    print(f"{len(left)} card IDs are still used as one byte")
    return 1 if left else 0


if __name__ == "__main__":
    sys.exit(main())
