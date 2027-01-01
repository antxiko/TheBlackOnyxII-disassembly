#!/usr/bin/env python3
"""Todas las imagenes y los sonidos, de una pasada. Cada escena se monta escribiendo en la memoria las variables que dice el listado, y luego
corre el juego. Los mapas, los bichos y las voces salen de las tablas de la ROM. Uso: escenas.py <imagenes> <sonidos> [cuales]"""
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import numpy as np  # noqa: E402
import partida as J  # noqa: E402
import psg_sintesis as ps  # noqa: E402
import vdp  # noqa: E402
from maquina import Maquina, imagen  # noqa: E402
from PIL import Image  # noqa: E402

CAR = sys.argv[1] if len(sys.argv) > 1 else "work/web/img"
SON = sys.argv[2] if len(sys.argv) > 2 else "work/web/audio"
CPU = 3579545.0


def gif(t, nombre, corte=None, escala=1, pausa=0):
    ims, cu = [], []
    for c, ix in t:
        im = imagen(ix)
        im = im.crop(corte) if corte else im
        im = im.resize((im.width * escala, im.height * escala), Image.NEAREST) if escala > 1 else im
        if ims and ims[-1].tobytes() == im.tobytes():
            continue
        ims.append(im)
        cu.append(c)
    cu.append(t[-1][0] + 2)
    ms = [10 * max(2, round(b * 100 / 60) - round(a * 100 / 60)) for a, b in zip(cu, cu[1:])]
    ms[-1] += pausa
    p = os.path.join(CAR, nombre + ".gif")
    ims[0].save(p, save_all=True, append_images=ims[1:], duration=ms, loop=0, optimize=False, disposal=1)
    print("%-16s %4d imagenes %5.1f s %5d KB" % (nombre, len(ims), sum(ms) / 1000, os.path.getsize(p) // 1024), flush=True)


def png(m, nombre, corte=None, escala=2):
    im = imagen(m.indices())
    im = im.crop(corte) if corte else im
    im.convert("RGB").resize((im.width * escala, im.height * escala), Image.NEAREST).save(os.path.join(CAR, nombre + ".png"))


def onda(ev, ini, fin):
    """Los registros del PSG, escritos cada uno en su momento, a sonido."""
    reg, cuadros, k = [0] * 16, [], 0
    reg[7] = 0xBF
    paso = CPU / 240
    for q in range(int((fin - ini) / paso) + 1):
        c = {}
        while k < len(ev) and ev[k][0] < ini + (q + 1) * paso:
            if ev[k][1] < 16:
                c[ev[k][1]] = ev[k][2]
            k += 1
        cuadros.append(sorted(c.items()))
    return ps.sintetiza(cuadros, 240, {7: 0xB8})


class Cinta:
    """Lo que se va viendo, de dos en dos cuadros, para un GIF."""
    def __init__(self, m=None, cada=3):
        self.m, self.t, self.cada = m, [], cada

    def __call__(self):
        if self.m and (not self.t or self.m.cuadro - self.t[-1][0] >= self.cada):
            self.t.append((self.m.cuadro, self.m.indices()))


AZUL, CREMA, NEGRA, FONDO = (100, 100, 255), (212, 193, 84), (255, 60, 220), (24, 24, 30)
SALAS = ("negro", "azul", "rojo", "rosa", "verde", "cian", "amarillo", "blanco")
SITIO = {0x5E4C: "TEMPLE", 0x5E94: "GEMS", 0x60BB: "BANK", 0x64B8: "SURGERY", 0x65CF: "EXAM", 0x6737: "DRUGS", 0x68E1: "ARMOR", 0x6BE1: "SHIELDS", 0x6D78: "WEAPONS", 0x6F91: "HELMS", 0x717B: "HAIR", 0x77B0: "KEIMATOBI"}
# lo de arriba del byte: lo que se encuentra. Lo de abajo: trampas y escaleras
ARRIBA = {1: (".", (230, 80, 70)), 2: ("!", (255, 60, 50)), 3: ("?", (200, 200, 120)), 4: ("hoyo", (230, 150, 60)), 5: ("luz", (130, 130, 150)), 6: ("gira", (200, 140, 230)), 7: ("gira", (200, 140, 230)), 8: ("ORACULO", (90, 240, 240)), 9: ("viento", (150, 200, 250)),
          10: ("salto", (250, 130, 210)), 11: ("LAMPARA", (255, 230, 90)), 12: ("RUBI", (255, 90, 90)), 13: ("ZAFIRO", (110, 150, 255)), 14: ("!", (255, 60, 50)), 15: ("!", (255, 60, 50))}
ABAJO = {3: ("falso", (150, 150, 150)), 6: ("gira", (200, 140, 230)), 7: ("gira", (200, 140, 230)), 8: ("paso", (90, 230, 120)), 9: ("viento", (150, 200, 250)), 10: ("salto", (250, 130, 210)), 11: ("fuente", (90, 200, 255))}
EN = {"hoyo": "pit", "luz": "dark", "gira": "spin", "ORACULO": "ORACLE", "viento": "wind", "salto": "warp", "LAMPARA": "LAMP", "RUBI": "RUBY", "ZAFIRO": "SAPPHIRE", "falso": "fake", "paso": "link", "fuente": "spring", "puerta": "gate", "palabra": "word"}


def plano(p, ingles=False, c=44):
    """Un piso, desde arriba: los muros y los sucesos de las tablas de la ROM."""
    from PIL import ImageDraw, ImageFont
    f, g = ImageFont.load_default(11), ImageFont.load_default(20)
    m = 18
    im = Image.new("RGB", (16 * c + 2 * m, 16 * c + 2 * m), FONDO)
    d = ImageDraw.Draw(im)
    tr = (lambda t: EN.get(t, t)) if ingles else (lambda t: t)
    for k in range(16):
        d.text((m + k * c + c // 2, 3), str(k), (150, 150, 150), f, anchor="ma")
        d.text((m - 3, m + k * c + c // 2), str(k), (150, 150, 150), f, anchor="rm")
    for y in range(16):
        for x in range(16):
            X, Y = m + x * c, m + y * c
            if p != J.CIUDAD:
                a, b = J.casilla(p, x, y)
                if 1 in [J.muro(p, x, y, l) for l in range(4)]:              # al lado de un muro secreto, el byte es adonde se sale al cruzarlo
                    if (a, b) != (x, y):
                        d.text((X + c // 2, Y + c // 2), "%d,%d" % (a, b), NEGRA, f, anchor="mm")
                    a = b = 0
                if a in ARRIBA:
                    t, q = ARRIBA[a]
                    d.text((X + c // 2, Y + (13 if len(t) > 1 else 15)), tr(t), q, g if len(t) == 1 else f, anchor="mm")
                if b in (1, 4):
                    d.polygon(((X + 15, Y + 37), (X + 22, Y + 25), (X + 29, Y + 37)), (90, 230, 120))
                if b in (2, 5):
                    d.polygon(((X + 15, Y + 27), (X + 22, Y + 39), (X + 29, Y + 27)), (90, 230, 120))
                if b in ABAJO:
                    d.text((X + c // 2, Y + 31), tr(ABAJO[b][0]), ABAJO[b][1], f, anchor="mm")
                if b == 13 and p == 0:
                    d.text((X + c // 2, Y + 31), tr("puerta"), (255, 255, 255), f, anchor="mm")
                if b == 15 and (p == 7 and (x, y) == (2, 1)):
                    d.text((X + c // 2, Y + 31), tr("palabra"), (255, 255, 255), f, anchor="mm")
            for l in range(4):
                w = J.muro(p, x, y, l)
                if w:
                    e = {0: (X + 1, Y + 1, X + c - 1, Y + 1), 1: (X + c - 1, Y + 1, X + c - 1, Y + c - 1), 2: (X + 1, Y + c - 1, X + c - 1, Y + c - 1), 3: (X + 1, Y + 1, X + 1, Y + c - 1)}[l]
                    d.line(e, {1: NEGRA, 2: AZUL, 3: CREMA}[w], 2)
    if p == J.CIUDAD:
        for x, y, l, r in J.sitios():
            if r in SITIO:
                d.text((m + x * c + c // 2, m + y * c + c // 2), SITIO[r], (255, 255, 255), f, anchor="mm")
    im.save(os.path.join(CAR, ("ciudad" if p == J.CIUDAD else "piso-%d%s" % (p, "_en" if ingles else "")) + ".png"), optimize=True)


def mapas():
    plano(J.CIUDAD)
    for p in range(8):
        plano(p)
        plano(p, True)


def bichos():
    """Los cuarenta, del banco 4: el grande."""
    from maquina import ROM
    W = Image.new("RGB", (8 * 100 - 4, 5 * 100 - 4), FONDO)
    for n in range(40):
        t, a = ROM[0xB0F8 + 3 * n], ROM[0xB0F9 + 3 * n] | ROM[0xB0FA + 3 * n] << 8
        al, an = t >> 4, t & 15
        x0, y0 = (48 - 8 * an) // 2, 46 - 8 * al
        im = Image.new("RGB", (48, 48))
        for f in range(al):
            for c in range(an):
                q = 0x10000 + a - 0x8000 + 16 * (f * an + c)
                for r in range(8):
                    for b in range(8):
                        k = ROM[q + 8 + r]
                        im.putpixel((x0 + 8 * c + b, y0 + 8 * f + r), vdp.PALETA[(k >> 4 if ROM[q + r] >> (7 - b) & 1 else k & 15) or 1])
        W.paste(im.resize((96, 96), 0), (n % 8 * 100, n // 8 * 100))
    W.save(os.path.join(CAR, "bichos.png"))


def crear():
    p = J.Partida.__new__(J.Partida)
    p.m, p.ve, p.dentro = J.Maquina(J.con(*J.SIN_VOZ, *J.SIN_CINTA)), None, False
    p.hasta(0x437A)
    p.cuadros(20)
    png(p.m, "portada")
    p.tecla("espacio")
    p.cuadros(60)
    png(p.m, "menu")
    c = p.ve = Cinta(p.m, 4)
    p.cuadros(20)
    for t in ("1", *"antxo", "intro") + ("derecha",) * 4 + ("abajo", "espacio", "abajo", "derecha", "espacio", "intro"):
        p.tecla(t, luego=22)
    p.cuadros(40)
    gif(c.t, "crear", pausa=800)


def calle():
    p = J.Partida(3)
    png(p.m, "templo")
    for k in range(3):
        p.ficha(k, oro=9000, piedras=12)
    p.m.mem[0xE842] = 0
    p.espera()
    e = p.m.guarda()
    for n, x, y, d, teclas in (("piedras", 7, 12, 3, ("espacio",)), ("peluqueria", 5, 13, 2, ("espacio", "1", "s")), ("banco", 7, 14, 3, ()), ("botica", 3, 1, 3, ())):
        p.m.recupera(e)
        p.pon(x, y, d)
        p.cuadros(50)
        for t in teclas:
            p.tecla(t, luego=50)
        png(p.m, "t-" + n, escala=1)
    p.m.recupera(e)
    x, y, d = next((x, y, d) for x, y, d, r in J.sitios() if r == 0x77B0)
    c = p.ve = Cinta(p.m, 4)
    p.pon(x, y, d)
    p.cuadros(140)
    print("KEIMATOBI en", x, y, d, "y acaba en", p.b(0xE82E), p.b(0xE82F))
    gif(c.t, "keimatobi", pausa=600)


def _viene(n, c=3, mago=True):
    """Un encuentro con ese bicho: en 4EA4h, en vez de sortearlo, su numero; y en 4E49h, que no falte."""
    p = J.Partida(c, cambios=((0x8E49, 0), (0x8E4A, 0), (0x8E4B, 0), (0x8EA4, 0x3E), (0x8EA5, n), (0x8EA6, 0)))
    for k in range(c):
        p.ficha(k, vida=90, entera=90, arma=8, fuerza=60, destreza=60)
    if mago:
        p.ficha(0, mago=7, magia=250, magia_entera=250, karma=100, arma=0, destreza=250)
    return p


HECHIZOS = "Spinner Terror Mallock Cloud Flame Run Ice Doubler Aqua Sonic Volt Fire Sunray Magma".split()


def hechizos():
    """Los catorce de la pelea."""
    for k, h in enumerate(HECHIZOS):
        for intento in range(12):
            p = _viene(38, 1)
            p.m.mem[0xE803] = (intento * 37 + 11) & 255
            p.cuadros(intento)
            p.pon(13, 2, 0, piso=2)
            p.hasta(0x5349)
            p.cuadros(20)
            p.tecla("s", luego=30)
            p.tecla("1", luego=40)
            if k >= 8:
                p.tecla("espacio", luego=40)
            p.tecla("abcdefghijklmn"[k], luego=50)
            p.tecla("n", luego=40)
            p.m.mem[0xE83F] = 2
            c = p.ve = Cinta(p.m, 4)
            p.cuadros(10)
            if k % 2 == 0:
                p.tecla("1", luego=5)
            try:
                r = p.hasta(0x6316, 0x6168, 0x5349, tope=1500)                   # el efecto, o ya se acabo el asalto
                while r != 0x5349 and p.m.z.ix != J.GRUPO:                  # el de otro
                    r = p.hasta(0x6316, 0x6168, 0x5349, tope=1500)
            except AssertionError:                                          # esta gente pedia otra cosa: con otra
                continue
            if r != 0x5349 and p.b(J.GRUPO + 44) < 250:
                p.cuadros(90)
                break
        if h != "Doubler":                                              # no se ve nada
            gif(c.t, "h-" + h.lower(), corte=(0, 88, 248, 192), pausa=500)


def pelea():
    p = _viene(8, 3, mago=False)
    c = p.ve = Cinta(p.m, 6)
    p.pon(13, 2, 0, piso=2)
    for _ in range(90):
        p.cuadros(20)
        if p.b(0xE841):
            p.tecla("a", luego=8)
            p.tecla("1", luego=8)
        elif p.m.cuadro - c.t[0][0] > 900:
            break
    gif(c.t, "pelea", pausa=500)


def oraculo():
    p = J.Partida(3)
    c = p.ve = Cinta(p.m, 5)
    p.pon(13, 7, 0, piso=0)
    for t in ("espacio", "1", "espacio", "y"):
        p.cuadros(70)
        p.tecla(t, luego=50)
    p.cuadros(60)
    print("oraculo: nivel de mago", p.b(J.GRUPO + 43), "magia", p.b(J.GRUPO + 45))
    gif(c.t, "oraculo", pausa=800)


def colores():
    """Las ocho salas de la diagonal, y las del camino."""
    p = J.Partida(3)
    W = Image.new("RGB", (4 * 100 - 4, 100 - 4), (255, 255, 255))
    for k, (a, b) in enumerate(((1, 5), (2, 5), (2, 4), (2, 2))):
        C = (0x10, 0x50, 0x90, 0xD0, 0x20, 0x70, 0xA0, 0xF0)
        p.pon(2, 6, 1, piso=6, kE83A=C[a], kE83B=C[b], kEC83=a, kEC84=b)
        W.paste(imagen(p.m.indices()).convert("RGB").crop((140, 0, 236, 96)), (k * 100, 0))
    W.resize((W.width * 2, W.height * 2), 0).save(os.path.join(CAR, "salas.png"))


def final():
    """El alma fuera del cuerpo, escrita en memoria, en la casilla del Cristal."""
    p = J.Partida(3)
    p.ficha(0, mago=7, magia=200, magia_entera=200)
    p.pon(1, 14, 0, piso=0)
    for a, v in ((0xEC8C, 60), (0xEC8F, 1), (0xEC90, 14), (0xEC91, 0), (0xEC92, 0), (0xEC95, 3), (0xEC97, 1)):
        p.m.mem[a] = v
    c = p.ve = Cinta(p.m, 30)
    p.pon(10, 8, 0, piso=0)
    for _ in range(9000):
        p.cuadros(1)
        if 0x4B17 <= p.m.z.pc < 0x4B2C:
            break
    p.cuadros(260)
    gif([(q // 4, i) for q, i in c.t], "leyenda", pausa=1500)                # cuatro veces mas deprisa
    png(p.m, "krakatoa")


def truco():
    p = J.Partida(1, truco="1")
    p.pon(9, 6, 2, piso=1)
    p.cuadros(30)
    png(p.m, "coordenadas")
    p = J.Partida(1, truco="2")
    p.pon(1, 14, 0, piso=0)
    p.espera()
    for t in "b":
        p.m.pulsa(t)
    p.m.teclas[2] &= ~(1 | 4 | 8 | 128) & 0xFF
    p.cuadros(40)
    p.m.pulsa()
    p.cuadros(60)
    print("truco", bytes(p.m.mem[J.GRUPO:J.GRUPO + 57]).hex(" "))
    png(p.m, "perfecto")


def palabra():
    p = J.Partida(3)
    p.ficha(1, mago=7, magia=200, magia_entera=200)
    c = p.ve = Cinta(p.m, 5)
    p.pon(2, 1, 2, piso=7)
    p.cuadros(40)
    for t in (*"gorri", "intro"):
        p.tecla(t, luego=14)
    p.cuadros(90)
    print("palabra:", hex(p.b(0xE722)))
    gif(c.t, "palabra", pausa=600)


def voces():
    """Los bancos 5, 6 y 7: cuatro bits por muestra, el volumen de una voz del PSG, a 220 ciclos cada una."""
    from maquina import ROM
    V = np.array([0.0] + [2 ** ((v - 15) / 2) for v in range(1, 16)])
    for b in (5, 6, 7):
        k = np.frombuffer(ROM[b * 0x4000:b * 0x4000 + 0x4000], dtype=np.uint8)
        x = V[np.column_stack([k >> 4, k & 15]).reshape(-1)]
        t = np.arange(int(len(x) * 220 / CPU * ps.MUESTREO)) * CPU / 220 / ps.MUESTREO
        o = np.interp(t, np.arange(len(x)), x)
        o = o - o.mean()
        o = (o / np.abs(o).max() * 29000).astype(np.int16)
        ps.a_mp3(o, os.path.join(SON, "voz%d.mp3" % b))
        print("voz", b, len(o) / ps.MUESTREO)


TODO = (mapas, bichos, crear, calle, hechizos, pelea, oraculo, colores, final, truco, palabra, voces)

if __name__ == "__main__":
    os.makedirs(CAR, exist_ok=True)
    os.makedirs(SON, exist_ok=True)
    for f in TODO:
        if len(sys.argv) < 4 or f.__name__ in sys.argv[3:]:
            f()
