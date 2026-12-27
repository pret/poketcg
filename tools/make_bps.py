#!/usr/bin/env python3
"""Create a BPS patch: make_bps.py original.gbc modified.gbc out.bps

Only the differences are stored, so the patch can be shared without sharing a ROM.
"""
import sys
import zlib

MIN_COPY = 12  # shortest run worth copying from elsewhere in the original
SOURCE_READ, TARGET_READ, SOURCE_COPY = 0, 1, 2
SUPPORTED_SHA1 = "0f8670a583255cff3e5b7ca71b5d7454d928fc48"


def number(n):
    out = bytearray()
    while True:
        x = n & 0x7F
        n >>= 7
        if n == 0:
            out.append(0x80 | x)
            return bytes(out)
        out.append(x)
        n -= 1


def match(a, i, b, j):
    n = 0
    while i + n < len(a) and j + n < len(b) and a[i + n] == b[j + n]:
        n += 1
    return n


def create(src, dst):
    index = {}
    for i in range(len(src) - MIN_COPY + 1):
        index.setdefault(src[i:i + MIN_COPY], []).append(i)
    out = bytearray(b"BPS1" + number(len(src)) + number(len(dst)) + number(0))
    literal = bytearray()
    copy_pos = pos = 0

    def flush():
        if literal:
            out.extend(number((len(literal) - 1) << 2 | TARGET_READ) + literal)
            literal.clear()

    while pos < len(dst):
        same = match(src, pos, dst, pos)
        best, best_at = 0, 0
        if same < 64:
            for at in index.get(dst[pos:pos + MIN_COPY], [])[:64]:
                n = match(src, at, dst, pos)
                if n > best:
                    best, best_at = n, at
        if same >= 4 and same >= best:
            flush()
            out.extend(number((same - 1) << 2 | SOURCE_READ))
            pos += same
        elif best >= MIN_COPY:
            flush()
            delta = best_at - copy_pos
            out.extend(number((best - 1) << 2 | SOURCE_COPY))
            out.extend(number(abs(delta) << 1 | (delta < 0)))
            copy_pos = best_at + best
            pos += best
        else:
            literal.append(dst[pos])
            pos += 1
    flush()
    for data in (src, dst):
        out.extend(zlib.crc32(data).to_bytes(4, "little"))
    out.extend(zlib.crc32(out).to_bytes(4, "little"))
    return bytes(out)


def main():
    if len(sys.argv) != 4:
        sys.exit(__doc__)
    import hashlib
    src = open(sys.argv[1], "rb").read()
    dst = open(sys.argv[2], "rb").read()
    if hashlib.sha1(src).hexdigest() != SUPPORTED_SHA1:
        sys.exit("error: the original ROM is not the US version this hack is based on")
    patch = create(src, dst)
    open(sys.argv[3], "wb").write(patch)
    print(f"{sys.argv[3]}: {len(patch)} bytes")


if __name__ == "__main__":
    main()
