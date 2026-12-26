"""El juego ejecutado (tools/maquina.py), comparado con lo que dicen los listados. Hace falta la BIOS de un MSX1."""
import os
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import bloques  # noqa: E402
import imagenes  # noqa: E402
import mapa  # noqa: E402
import modulos  # noqa: E402
import solucion  # noqa: E402
from maquina import Maquina  # noqa: E402
from partida import OBJETOS, Juego  # noqa: E402


class Carga(unittest.TestCase):
    def test_las_dos_cintas(self):
        """RUN"CAS:" deja en la memoria la base de datos, el interprete y los dibujos; los de la segunda parte, 2.920 bytes mas abajo de donde van."""
        for c in "ab":
            g = Maquina().carga(c)
            for m, o in (("aventura_" + c, 0x100), ("dibujos_" + c, modulos.MAL_PUESTO)):
                self.assertEqual(bytes(g.mem[o:o + modulos.tam(m)]), modulos.crudo(m), m)
            i = modulos.crudo("interprete")
            self.assertEqual(bytes(g.mem[0xB00A:0xB000 + len(i)]), i[10:])
        self.assertNotEqual(bytes(g.mem[0x833C:0xB000]), modulos.crudo("dibujos_b"))


class Solucion(unittest.TestCase):
    def test_primera_parte(self):
        _j, r = solucion.juega("a")
        self.assertEqual(len(r) - 1, len(solucion.ordenes("a")))
        self.assertIn("TUR KOS BON", r[-1][2])

    def test_segunda_parte(self):
        """Con los dibujos y la letra en su sitio."""
        _j, r = solucion.juega("b")
        self.assertEqual((r[-1][1], len(r) - 1), (37, len(solucion.ordenes("b"))))
        self.assertIn("meta final de tus aventuras", r[-1][2])

    def test_con_dos_troncos_vuelca(self):
        o = [x for x in solucion.ordenes("a")]
        k = o.index("COGER TRONCO GRUESO")
        j = Juego("a")
        for x in o[:k] + o[k + 11:-1]:
            t = j.orden(x)
        self.assertIn("es inestable y caes al agua", t)


class CintaRota(unittest.TestCase):
    def test_no_se_ve_nada(self):
        """La letra no esta donde se busca: la pantalla sale llena de basura, y no hay dibujos."""
        mala, buena = (Juego("b", titulo=1, arregla=v).g.indices() for v in (False, True))
        self.assertGreater((mala != 1).sum(), 2 * (buena != 1).sum())
        for v, colores in ((False, 2), (True, 6)):
            i = imagenes.empieza("b", arregla=v).g.indices()[8:imagenes.ALTO]
            self.assertEqual(len(set(i.flatten().tolist())) >= 5, colores >= 5)


class Clave(unittest.TestCase):
    def test_otra_clave(self):
        """Con cualquier otra tambien se entra, pero sin balsa."""
        j = Juego("b")
        self.assertIn("Has entrado mediante una clave falsa", j.orden("PEPE"))
        self.assertEqual((j.marca(38), j.marca(181)), (10, 0))


class Estancias(unittest.TestCase):
    def test_los_bloques(self):
        """Cada bloque, empujado en el juego, abre o cierra el muro que dice la tabla."""
        j = Juego("a")
        m = j.g.guarda()
        for n, v in bloques.bloques().items():
            for lado, cual, k, abre in v:
                j.g.vuelve(m)
                j.pon_marca(97, 1), j.pon_marca(82, 255), j.pon_marca(81, 255)
                for q in range(10):
                    j.pon_marca(bloques.MURO + q, 0 if abre else 255)
                j.a(n).hasta_linea()
                self.assertIn("Oyes mecanismos ocultos", j.orden(("EMPUJAR %s %s" % (lado, cual)).strip().upper()), (n, lado, cual))
                self.assertEqual([q for q in range(10) if (j.marca(bloques.MURO + q) != 0) == abre], [k], (n, lado, cual))


class Mapa(unittest.TestCase):
    def test_los_textos_son_los_del_juego(self):
        for c in "ab":
            j = imagenes.empieza(c)
            m = j.g.guarda()
            for s in mapa.sitios(c):
                imagenes.lleva(j, m, s["n"])
                t = "".join(s["texto_es"].split()).rstrip(".")
                if s["n"] == 37:                                 # se para en la primera tecla
                    t = t[:t.index("Peroeso")]
                self.assertIn(t, "".join(j.texto.split()), (c, s["n"]))


class Secretos(unittest.TestCase):
    def test_el_idolo_de_oro(self):
        """Dar a Xtabai el de oro es la muerte; el de barro abre el paso."""
        for o, vivo in ((20, False), (5, True)):
            j = imagenes.empieza("b")
            j.pon_objeto(6, 254), j.pon_objeto(o, 254), j.pon_marca(38, 34)
            t = j.orden("DAR IDOLO %s A MUJER" % ("BARRO" if vivo else "ORO"))
            self.assertEqual(("te deja el paso franco" in t, "torbellino que te arrastra" in t), (vivo, not vivo))
            self.assertEqual(j.g.mem[OBJETOS + 6], 254 if vivo else j.g.mem[OBJETOS + 6])


if __name__ == "__main__":
    unittest.main()
