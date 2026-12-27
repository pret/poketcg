#!/usr/bin/env python3
"""Make a one-page browser patcher from two builds.

    make_patcher.py original.gbc modified.gbc out.html "Page title" saved_name.gbc

The page holds only a BPS patch (the differences), never a game. Before writing it,
this script applies the patch to the original and checks the result is the modified
build byte for byte, so a bad patch never gets published.
"""
import base64
import hashlib
import os
import sys
import zlib

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from make_bps import SUPPORTED_SHA1, create  # noqa: E402


def apply(src, p):
    """Same steps as the page's JavaScript, used to check the patch."""
    i = 4

    def num():
        nonlocal i
        d, k = 0, 1
        while True:
            x = p[i]
            i += 1
            d += (x & 127) * k
            if x & 128:
                return d
            k *= 128
            d += k

    end = len(p) - 12
    if num() != len(src) or zlib.crc32(src) != int.from_bytes(p[end:end + 4], "little"):
        raise ValueError("patch does not fit this original")
    out = bytearray(num())
    meta = num()  # read first: `i += num()` would use the old i
    i += meta
    n = c = 0
    while i < end:
        d = num()
        length, action = d // 4 + 1, d & 3
        if action == 0:
            out[n:n + length] = src[n:n + length]
        elif action == 1:
            out[n:n + length] = p[i:i + length]
            i += length
        elif action == 2:
            x = num()
            c += -(x >> 1) if x & 1 else x >> 1
            out[n:n + length] = src[c:c + length]
            c += length
        else:
            raise ValueError("unsupported patch action")
        n += length
    return bytes(out)


PAGE = '''<!DOCTYPE html>
<html lang="en"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<title>@TITLE@</title>
<style>
:root{color-scheme:light dark}
body{font:17px/1.5 system-ui,sans-serif;max-width:34rem;margin:0 auto;padding:2rem 1.25rem}
h1{font-size:1.5rem;line-height:1.2}
label,a.dl{display:block;text-align:center;padding:1rem;border-radius:.6rem;background:#2b4fa8;color:#fff;font-weight:600;cursor:pointer;text-decoration:none;margin:1rem 0}
input{position:absolute;opacity:0;width:1px;height:1px}
input:focus-visible+label{outline:3px solid #e0a020;outline-offset:3px}
#msg{min-height:3rem}
small{opacity:.7}
</style></head><body>
<h1>@TITLE@</h1>
<p>Choose your own US copy of the Game Boy Color game (a <b>.gbc</b> file, unzipped). This page makes the patched game on your device. Nothing is uploaded, and your original file isn't changed.</p>
<input type="file" id="rom"><label for="rom">Choose game file</label>
<div id="msg" role="status"></div>
<p>Open the new file in any Game Boy Color emulator. Unofficial fan project. No game is included.</p>
<p><small>Built from commit @COMMIT@.</small></p>
<script>
const PATCH="@PATCH@";
function crc32(d){let c=~0;for(const b of d){c^=b;for(let k=0;k<8;k++)c=c&1?c>>>1^0xEDB88320:c>>>1}return ~c>>>0}
function applyBps(s,p){
  const le=o=>(p[o]|p[o+1]<<8|p[o+2]<<16|p[o+3]<<24)>>>0,end=p.length-12;let i=4,n=0,c=0;
  function num(){let d=0,k=1;for(;;){const x=p[i++];d+=(x&127)*k;if(x&128)return d;k*=128;d+=k}}
  const size=num();
  if(s.length!==size||crc32(s)!==le(end))throw Error("wrong");
  const o=new Uint8Array(num()),meta=num();i+=meta;
  while(i<end){const d=num(),l=Math.floor(d/4)+1,a=d&3;
    if(a===0){o.set(s.subarray(n,n+l),n)}
    else if(a===1){o.set(p.subarray(i,i+l),n);i+=l}
    else if(a===2){const x=num();c+=(x&1?-1:1)*(x>>1);o.set(s.subarray(c,c+l),n);c+=l}
    else throw Error("bad patch");
    n+=l}
  if(crc32(o)!==le(end+4))throw Error("bad result");
  return o}
const patch=Uint8Array.from(atob(PATCH),c=>c.charCodeAt(0));
if(typeof document!=="undefined")document.getElementById("rom").onchange=async e=>{
  const f=e.target.files[0],m=document.getElementById("msg");if(!f)return;m.textContent="Working\\u2026";
  try{const out=applyBps(new Uint8Array(await f.arrayBuffer()),patch);
    const a=document.createElement("a");a.className="dl";a.download="@SAVE@";
    a.href=URL.createObjectURL(new Blob([out],{type:"application/octet-stream"}));a.textContent="Save patched game";
    m.replaceChildren("Done. The result was checked and is correct.",a)}
  catch(x){m.textContent=x.message==="wrong"?"That isn't the right file. You need the unmodified US version, unzipped, ending in .gbc.":"Something went wrong: "+x.message}
  e.target.value=""};
</script></body></html>
'''


def main():
    if len(sys.argv) not in (6, 7):
        sys.exit(__doc__)
    src = open(sys.argv[1], "rb").read()
    dst = open(sys.argv[2], "rb").read()
    out, title, save = sys.argv[3], sys.argv[4], sys.argv[5]
    commit = sys.argv[6] if len(sys.argv) == 7 else "unknown"
    if hashlib.sha1(src).hexdigest() != SUPPORTED_SHA1:
        sys.exit("The original is not the unmodified US game.")
    patch = create(src, dst)
    if apply(src, patch) != dst:
        sys.exit("The patch does not rebuild the modified game; nothing written.")
    page = (PAGE.replace("@TITLE@", title).replace("@SAVE@", save)
            .replace("@COMMIT@", commit[:7])
            .replace("@PATCH@", base64.b64encode(patch).decode()))
    with open(out, "w") as f:
        f.write(page)
    print(f"{out}: {len(patch)} byte patch, makes {save} "
          f"(sha1 {hashlib.sha1(dst).hexdigest()})")


if __name__ == "__main__":
    main()
