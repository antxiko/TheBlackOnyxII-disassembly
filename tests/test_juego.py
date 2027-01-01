"""El cartucho ejecutado. Hace falta la BIOS de un MSX japones (variable MSX_BIOS)."""
import os
import sys
import unittest

sys.path.insert(0, os.path.join(os.path.dirname(os.path.dirname(os.path.abspath(__file__))), "tools"))
import partida as J  # noqa: E402


class Juego(unittest.TestCase):
    def test_la_palabra_es_el_nombre_del_mago(self):
        for quien, abre in (("gorri", 0x23), ("antxo", 0)):
            p = J.Partida(2)
            p.ficha(1, mago=7)
            p.pon(2, 1, 2, piso=7)
            p.cuadros(40)
            for t in (*quien, "intro"):
                p.tecla(t, luego=14)
            p.cuadros(90)
            self.assertEqual(p.b(0xE722), abre)

    def test_el_alma_encuentra_el_Cristal(self):
        p = J.Partida(3)
        p.ficha(0, mago=7, magia=200)
        p.pon(1, 14, 0, piso=0)
        for a, v in ((0xEC8C, 60), (0xEC8F, 1), (0xEC90, 14), (0xEC91, 0), (0xEC92, 0), (0xEC95, 3), (0xEC97, 1)):
            p.m.mem[a] = v
        p.pon(10, 8, 0, piso=0)
        self.assertEqual(p.hasta(0x4AA8, tope=2000), 0x4AA8)
        self.assertEqual((p.b(J.GRUPO + 37) & 2, p.b(J.GRUPO + 52) & 0x1C), (2, 0x1C))

    def test_el_truco(self):
        p = J.Partida(1, truco="2")
        p.espera()
        p.m.teclas[2] &= ~(1 | 4 | 8 | 128) & 0xFF
        p.cuadros(40)
        p.m.pulsa()
        self.assertEqual([p.b(J.GRUPO + k) for k in (12, 13, 14, 15, 16)], [100] * 4 + [9])


if __name__ == "__main__":
    unittest.main()
