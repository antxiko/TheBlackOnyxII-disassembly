"""Lo que el reensamblado no puede cazar. Sin numpy ni PIL ni BIOS: solo la ROM y los listados."""
import collections
import hashlib
import json
import os
import re
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
V = ("pueblo", "mazmorra")


def lee(*r):
    with open(os.path.join(RAIZ, *r), encoding="utf-8") as f:
        return f.read()


with open(os.path.join(RAIZ, "blackonyx2.rom"), "rb") as _f:
    ROM = _f.read()
ASM = {v: lee("src", v + ".asm") for v in V}
NOTAS = {v: lee("src", v + ".notes") for v in V}
M = ROM[0x8000:0x10000]


def instrucciones(v):
    return [(int(m.group(2), 16), ";" in m.group(3)) for m in re.finditer(r"^\t(?!def[bwms])([^;\n]+?)\s*;([0-9a-f]{4})(.*)$", ASM[v], re.M)]


class Listados(unittest.TestCase):
    def test_la_rom(self):
        self.assertEqual(hashlib.sha1(ROM).hexdigest(), "2588b9ade775b93f03fd4b17fd3f78ba70b556d6")

    def test_cuarenta_por_ciento_comentado(self):
        for v in V:
            i = instrucciones(v)
            self.assertGreaterEqual(100 * sum(c for _, c in i), 40 * len(i), v)

    def test_las_llamadas_tienen_nombre(self):
        for v in V:
            self.assertLessEqual(set(re.findall(r"call (?:n?[zc],|p[oe]?,|m,)?(L_[0-9A-F]{4})", ASM[v])), set())

    def test_notas_en_su_sitio(self):
        for v in V:
            donde, hay = [int(x, 16) for x in re.findall(r"^C 0x([0-9A-F]{4})", NOTAS[v], re.M)], {a for a, _ in instrucciones(v)}
            self.assertEqual([hex(d) for d in donde if d not in hay], [])
            self.assertEqual([hex(d) for d, n in collections.Counter(donde).items() if n > 1], [])

    def test_ni_un_byte_de_los_programas_sin_explicar(self):
        for v in V:
            dueno = bytearray(0x8000)
            for k, a, b in json.loads(lee("work", v + ".trace.json"))["blocks"]:
                if k == "c":
                    dueno[a - 0x4000:b - 0x4000] = b"\x01" * (b - a)
            for a, b in re.findall(r"^D 0x([0-9A-F]{4}) 0x([0-9A-F]{4})", NOTAS[v], re.M):
                a, b = int(a, 16) - 0x4000, int(b, 16) - 0x4000
                self.assertFalse(any(dueno[a:b]), hex(a))
                dueno[a:b] = b"\x02" * (b - a)
            self.assertEqual(dueno.count(0), 0, v)

    def test_los_bancos_de_datos_dan_la_rom(self):
        for b in range(4, 8):
            o = bytearray()
            for x in re.findall(r"^\tdefb ([^\t]+)", lee("src", "banco%d.asm" % b), re.M):
                o += bytes(int(n.rstrip("h"), 16) for n in x.split(","))
            self.assertEqual(bytes(o), ROM[b * 0x4000:b * 0x4000 + 0x4000], b)

    def test_el_Cristal_esta_cerrado(self):
        """La casilla (10,8) del piso 0 solo tiene muros secretos, y los de alrededor llevan al otro lado."""
        muro = lambda x, y, l: M[0x7000 + 16 * y + x] >> (6 - 2 * l) & 3   # noqa: E731
        self.assertEqual([muro(10, 7, 2), muro(11, 8, 3), muro(10, 9, 0), muro(9, 8, 1)], [1] * 4)
        va = lambda x, y: (M[0x7800 + 16 * y + x] >> 4, M[0x7800 + 16 * y + x] & 15)   # noqa: E731
        self.assertEqual([va(10, 7), va(11, 8), va(10, 9), va(9, 8)], [(10, 9), (10, 7), (9, 8), (11, 8)])

    def test_speed_y_power_no_hacen_nada(self):
        """De la segunda mitad de los amuletos solo se miran los bits 2, 3 y 4, y los dos de matar que pide cada bicho."""
        self.assertEqual(sorted(set(re.findall(r"ld a,\(ix\+034h\)[^\n]*\n\tbit (\d),a", ASM["mazmorra"]))), ["2", "3", "4"])
        self.assertTrue(all(M[0x2C14 + 11 * n + 10] < 3 for n in range(40)))

    def test_los_bichos(self):
        for p in range(1, 8):
            self.assertEqual(sum(M[0x2B3B + 12 * p:0x2B47 + 12 * p]), 100)
            self.assertTrue(all(n <= 40 for n in M[0x2ADB + 12 * p:0x2AE7 + 12 * p]))


if __name__ == "__main__":
    unittest.main()
