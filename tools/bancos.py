#!/usr/bin/env python3
"""Los bancos de datos (del 4 al 7), de la ROM a un listado por banco.

Cada linea de src/bancos.txt es un bloque: banco, desde, hasta, forma, nombre y que es.
Uso: bancos.py ROM src/bancos.txt CARPETA
"""
import sys

ANCHO = {"caracteres": 8, "sprites": 16, "colores": 16, "planos": 16, "voz": 16, "pieza": 14, "cuadros": 4, "bytes": 16, "palabras": 8, "parejas": 2, "fila64": 16, "pieza9": 21, "relleno": 16}
CUANTO = {"caracteres": ("caracter", 8), "sprites": ("sprite", 32), "colores": ("colores del sprite", 16), "planos": ("bloque", 32), "pieza": ("pieza", 224), "cuadros": ("cuadro", 4), "pieza9": ("pieza", 336), "fila64": ("linea", 64)}


def lineas(k, a, b, forma, org, nombre):
    n, paso = ANCHO[forma], CUANTO.get(forma)
    o = []
    assert forma != "relleno" or len(set(k[a:b])) == 1, (nombre, hex(a))
    base = int(nombre.split("@")[1]) if "@" in nombre else 0
    for i in range(a, b, n):
        t = k[i:min(i + n, b)]
        que = ""
        if paso and (i - a) % paso[1] == 0:
            que = "  %s %d" % (paso[0], (i - a) // paso[1] + base)
        if forma == "palabras":
            o.append("\tdefw " + ",".join("0%04Xh" % (t[j] | t[j + 1] << 8) for j in range(0, len(t), 2)) + "\t; %04x" % (i + org))
        elif forma == "parejas":
            que = "  a la altura %d, la formacion %d" % (t[0], t[1]) if len(t) == 2 else "  fin"
            o.append("\tdefb " + ",".join("0%02Xh" % x for x in t) + "\t; %04x%s" % (i + org, que))
        else:
            o.append("\tdefb " + ",".join("0%02Xh" % x for x in t) + "\t; %04x%s" % (i + org, que))
    return o


def main():
    r = open(sys.argv[1], "rb").read()
    bancos = {}
    for l in open(sys.argv[2], encoding="utf-8"):
        l = l.rstrip("\n")
        if l and l[0] != "#":
            b, x, y, f, nom, *d = l.split(" ", 5)
            bancos.setdefault(int(b), []).append((int(x, 16), int(y, 16), f, nom, d[0] if d else ""))
    for b, bl in sorted(bancos.items()):
        k = r[b * 0x4000:b * 0x4000 + 0x4000]
        org = 0x8000
        o = ["; The Black Onyx II - banco %d, solo datos. Se ve en 8000h" % b, "\torg 08000h", ""]
        p = org
        for x, y, f, nom, d in bl:
            assert x == p and y > x, (b, hex(x), hex(p))
            p = y
            o += ["; " + "-" * 70, "; %s%s" % (nom.split("@")[0].replace("_", " "), (": " + d) if d else ""), "; " + "-" * 70, nom.split("@")[0] + ":"]
            o += lineas(k, x - org, y - org, f, org, nom) + [""]
        assert p == org + 0x4000, (b, hex(p))
        open("%s/banco%d.asm" % (sys.argv[3], b), "w", encoding="utf-8", newline="\n").write("\n".join(o) + "\n\tend\n")


if __name__ == "__main__":
    main()
