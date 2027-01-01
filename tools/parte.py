#!/usr/bin/env python3
"""Corta de la ROM los dos programas de 32 KB (el pueblo, bancos 0 y 1; el laberinto, 2 y 3) y, con --junta, vuelve a montarla entera con lo
que sale de ensamblar los seis listados, y mira que sea la misma."""
import os
import subprocess
import sys

W = os.environ.get("W", "work")
with open("blackonyx2.rom", "rb") as f:
    R = f.read()
if "--junta" not in sys.argv:
    for i, n in enumerate(("pueblo", "mazmorra")):
        with open("%s/%s.rom" % (W, n), "wb") as f:
            f.write(R[i * 0x8000:i * 0x8000 + 0x8000])
else:
    t = b""
    for n in ("pueblo", "mazmorra", "banco4", "banco5", "banco6", "banco7"):
        s = "%s/%s.bin" % (W, n)
        if n.startswith("banco"):
            subprocess.check_call(["pasmo", "--bin", "src/%s.asm" % n, s])
        with open(s, "rb") as f:
            t += f.read()
    if t != R:
        print("DIFIERE", len(t), len(R))
        sys.exit(1)
    print("OK: la ROM entera, %d bytes, sale de sus listados byte a byte" % len(t))
