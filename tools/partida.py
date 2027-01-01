#!/usr/bin/env python3
"""Los mapas del cartucho, y lo justo para hacer un grupo con las teclas y ponerlo donde se quiera escribiendo en la memoria."""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from maquina import ROM, Maquina  # noqa: E402

NORTE, ESTE, SUR, OESTE = range(4)
GRUPO, ELLOS, FICHA = 0xE8F2, 0xE8F2 + 57 * 5, 57
CIUDAD = 8                                                                  # el plano que va en el pueblo; del 0 al 7, los del laberinto


def muro(p, x, y, lado):
    """0 libre, 1 puerta secreta, 2 muro, 3 puerta."""
    return ROM[(0x100 if p == CIUDAD else 0xF000 + 256 * p) + 16 * (y & 15) + (x & 15)] >> (6 - 2 * lado) & 3


def casilla(p, x, y):
    """(lo que se encuentra, la trampa o la escalera)."""
    b = ROM[(0x200 if p == CIUDAD else 0xF800 + 256 * p) + 16 * (y & 15) + (x & 15)]
    return b >> 4, b & 15


def sitios():
    """[(x, y, hacia, rutina)] de la tabla 5C1Bh del pueblo."""
    a, o = 0x1C1B, []
    while ROM[a] != 0xFF:
        o.append((ROM[a], ROM[a + 1], ROM[a + 2], ROM[a + 3] | ROM[a + 4] << 8))
        a += 5
    return o


def con(*cambios):
    """La ROM con esos bytes cambiados: (sitio en el fichero, valor)."""
    r = bytearray(ROM)
    for a, v in cambios:
        r[a] = v
    return bytes(r)


SIN_VOZ = ((0x1B1F, 0xC9),)                                                 # habla, un RET: dos segundos menos cada vez
SIN_CINTA = ((0x4EE5, 0xC9),)                                               # guarda_una_ficha, un RET: no hay cinta puesta
TECLA_P, TECLA_M = 0x44F5, 0x4128                                           # donde espera una tecla el pueblo, y donde el laberinto
VUELTA_P, VUELTA_M = 0x44A6, 0x404B


class Partida:
    def __init__(self, cuantos=1, truco=None, cambios=()):
        m = self.m = Maquina(con(*SIN_VOZ, *SIN_CINTA, *cambios))
        self.ve = None
        if truco:
            m.pulsa(*"01234567")                                             # las ocho a la vez, que es lo que mira 4300h
        self.hasta(0x4360)
        m.cuadros(2)
        m.pulsa()
        self.hasta(0x437A)
        self.cuadros(40)
        self.tecla(truco or "espacio")
        self.cuadros(60)
        for k in range(cuantos):
            self.personaje(("antxo", "gorri", "lupe", "tana", "beltz")[k], k)
        assert self.b(0xE8B4) == cuantos, self.b(0xE8B4)
        self.dentro = False
        self.m.mem[0xE842] = 0                                               # que no salga nadie nada mas empezar
        self.tecla("2")
        self.hasta(TECLA_P)

    def personaje(self, nombre, k=0):
        for t in ("1", *nombre, "intro"):
            self.tecla(t, luego=30)
        for t in ("derecha",) * (2 * k) + ("espacio", "abajo", "abajo", "espacio", "intro", "y", "intro", "n"):
            self.tecla(t, luego=20)
        self.cuadros(20)

    def cuadros(self, n):
        for _ in range(n):
            self.m.cuadros(1)
            if self.ve:
                self.ve()

    def hasta(self, *ds, tope=4000):
        for _ in range(tope):
            r = self.m.hasta(*ds, tope=1)
            if r in ds:
                return r
            if self.ve:
                self.ve()
        raise AssertionError("no llega a %s: %04X" % (["%04X" % d for d in ds], self.m.z.pc))

    def tecla(self, t, n=5, luego=7):
        self.m.pulsa(t)
        self.cuadros(n)
        self.m.pulsa()
        self.cuadros(luego)

    def b(self, a):
        return self.m.mem[a]

    def w(self, a):
        return self.m.mem[a] | self.m.mem[a + 1] << 8

    def espera(self):
        self.hasta(TECLA_M if self.dentro else TECLA_P)

    def pon(self, x, y, hacia, piso=None, **v):
        """El grupo, ahi. Con piso, dentro del laberinto: se entra por 5E59h, como desde la puerta del templo."""
        m = self.m
        self.espera()
        if piso is not None and not self.dentro:
            m.mem[0xE82E], m.mem[0xE82F] = 1, 14                             # una casilla en la que no hay nada
            m.z.pc = 0x5E59
            self.hasta(0x4000)
            self.hasta(TECLA_M)
            self.dentro = True
        m.mem[0xE82E], m.mem[0xE82F], m.mem[0xE831] = x, y, hacia
        if piso is not None:
            m.mem[0xE830], m.mem[0xEC8A], m.mem[0xEC8B] = piso, 0, 0          # con luz, como con Lantern
        for k, q in v.items():
            m.mem[int(k[1:], 16)] = q
        m.z.pc = (0x4901 if piso is not None else VUELTA_M) if self.dentro else VUELTA_P
        self.cuadros(30)

    def ficha(self, k, **v):
        a = GRUPO + FICHA * k
        D = {"vida": 12, "entera": 13, "destreza": 14, "fuerza": 15, "arma": 16, "defensa": 17, "escudo": 20, "casco": 21, "armadura": 22, "nivel": 27, "frasco": 36, "visto": 37, "karma": 40, "mago": 43,
             "magia": 44, "magia_entera": 45, "lleva": 49, "amuletos1": 51, "amuletos2": 52, "piedras": 53}
        for n, x in v.items():
            if n == "oro":
                self.m.mem[a + 32], self.m.mem[a + 33] = x & 255, x >> 8
            else:
                self.m.mem[a + D[n]] = x
