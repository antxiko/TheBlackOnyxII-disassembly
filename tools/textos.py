#!/usr/bin/env python3
"""Los textos del cartucho: los bytes de A6h para arriba son kana; 5Ch cambia entre hiragana y katakana, y el estado se queda.
El pueblo son los bancos 0 y 1 (4000h-BFFFh) y el laberinto, el 2 y el 3, que se ven en el mismo sitio."""
import os
import unicodedata

AQUI = os.path.dirname(os.path.abspath(__file__))
with open(os.path.join(AQUI, "..", "blackonyx2.rom"), "rb") as _f:
    ROM = _f.read()
K = "ヲァィゥェォャュョッーアイウエオカキクケコサシスセソタチツテトナニヌネノハヒフヘホマミムメモヤユヨラリルレロワン゛゜"
PARTE = {"pueblo": 0, "mazmorra": 0x8000}


def texto(v, a, kata=False, fin=0):
    """(texto, direccion de detras, estado)."""
    o, i = "", a - 0x4000 + PARTE[v]
    while ROM[i] != fin:
        c = ROM[i]
        i += 1
        if c == 0x5C:
            kata = not kata
        elif c == 13:
            o += "\n"
        elif 0xA6 <= c <= 0xDF:
            k = K[c - 0xA6]
            o += k if kata or c >= 0xDE or k == "ー" else chr(ord(k) - 0x60)
        elif c == 0xA1:
            o += "。"
        elif 32 <= c < 127:
            o += chr(c)
        else:
            o += "<%02X>" % c
    return unicodedata.normalize("NFC", o.replace("゛", "゙").replace("゜", "゚")), 0x4000 + i + 1 - PARTE[v], kata
