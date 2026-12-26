"""Lo que dicen los listados, comprobado sin ejecutar el juego. Sin numpy ni PIL."""
import glob
import hashlib
import json
import os
import re
import shutil
import sys
import tempfile
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import aventura as A  # noqa: E402
import bloques  # noqa: E402
import mapa  # noqa: E402
import modulos  # noqa: E402
import monta_cintas  # noqa: E402

BD = {c: A.Daad(A.memoria([(modulos.crudo("aventura_" + c), 0x100), (modulos.crudo("dibujos_" + c), modulos.org("dibujos_" + c))]), {}) for c in "ab"}


def lee(*p):
    with open(os.path.join(RAIZ, *p), encoding="utf-8") as f:
        return f.read()


class Cinta(unittest.TestCase):
    def test_las_cintas_se_montan(self):
        """Con los nueve trozos salen las dos cintas. make verify lo hace con lo reensamblado."""
        d = tempfile.mkdtemp(dir=os.path.join(RAIZ, "work"))
        try:
            for m in modulos.MODULOS:
                with open(os.path.join(d, m + ".bin"), "wb") as f:
                    f.write(modulos.crudo(m))
            for c, h in monta_cintas.sumas().items():
                self.assertEqual(hashlib.sha256(monta_cintas.monta(c, d)).hexdigest(), h)
        finally:
            shutil.rmtree(d)

    def test_la_misma_pantalla_y_el_mismo_interprete(self):
        self.assertEqual(modulos.cuerpo("a", "08_raw_10"), modulos.cuerpo("b", "12_raw_10"))
        self.assertEqual(modulos.cuerpo("a", "11_raw_10"), modulos.cuerpo("b", "15_raw_10"))

    def test_los_bloques_cuadran(self):
        """La suma de comprobacion de cada bloque rapido da cero: no hay ni un bit mal en el volcado."""
        for c, fs in modulos.FICHEROS.items():
            for f, _p in fs[1:]:
                x = 0
                for v in modulos.lee(modulos.W, "cinta_" + c, f + ".bin"):
                    x ^= v
                self.assertEqual(x, 0, (c, f))


class CintaRota(unittest.TestCase):
    def test_la_direccion_equivocada(self):
        """ld ix,nn de 0xD538: donde pone los dibujos. Las dos caras dicen 0x77D4, y la cabecera de los de la segunda, 0x833C."""
        for c, quiere in (("a", 0x77D4), ("b", 0x833C)):
            b = modulos.crudo("cargador_" + c)
            self.assertEqual(b[0x38:0x3A], b"\xDD\x21")
            self.assertEqual(b[0x3A] | b[0x3B] << 8, modulos.MAL_PUESTO)
            d = modulos.crudo("dibujos_" + c)
            k = 0xAFEF - modulos.org("dibujos_" + c)
            self.assertEqual((d[k] | d[k + 1] << 8, modulos.org("dibujos_" + c)), (quiere, quiere))
            self.assertEqual(modulos.org("dibujos_" + c) + len(d), 0xB000)


class Listados(unittest.TestCase):
    def test_todo_explicado(self):
        for m in modulos.CODIGO:
            org, hecho = modulos.org(m), bytearray(modulos.tam(m))
            for k, a, b in json.loads(lee("work", m + ".trace.json"))["blocks"]:
                if k == "c":
                    hecho[a - org:b - org] = b"\1" * (b - a)
            for ln in lee("src", m + ".notes").splitlines():
                if ln.startswith("D "):
                    a, b = (int(x, 0) for x in ln.split()[1:3])
                    hecho[a - org:b - org] = b"\1" * (b - a)
            self.assertEqual(hecho.count(0), 0, m)

    def test_los_datos_con_nombre(self):
        """En la base de datos no queda ni un byte sin saber que es; en los dibujos, cinco sueltos."""
        for c in "ab":
            self.assertNotIn("DATA_resto", lee("src", "aventura_%s.asm" % c))
            self.assertEqual(len(re.findall("DATA_resto", lee("src", "dibujos_%s.asm" % c))), 3)

    def test_rutinas_con_nombre(self):
        for m in modulos.CODIGO:
            self.assertEqual(re.findall(r"\tcall (L_[0-9A-Fa-f]{4})", lee("src", m + ".asm")), [], m)

    def test_comentarios(self):
        n = [x for x in lee("src", "interprete.asm").splitlines() if re.match(r"^\t.*;[0-9a-f]{4}", x)]
        self.assertGreater(len(n), 3700)
        self.assertGreater(sum(x.count(";") > 1 for x in n) / len(n), 0.38)

    def test_segunda_linea(self):
        for m in modulos.MODULOS:
            self.assertRegex(lee("src", m + ".asm").splitlines()[1], r"^; LOS TEMPLOS SAGRADOS - MSX \(Dinamic\) - ")


class Aventura(unittest.TestCase):
    def test_cifras(self):
        self.assertEqual([(d.n_loc, d.n_obj, d.n_men, d.n_sis, d.n_pro) for d in BD.values()], [(39, 49, 175, 216, 30), (78, 25, 149, 188, 34)])
        self.assertEqual([len(d.vocabulario()) for d in BD.values()], [361, 326])
        self.assertEqual([len(d.ordenes()) for d in BD.values()], [577, 589])
        for d in BD.values():
            d.ordenes()
            self.assertEqual(d.mal, [])

    def test_la_clave(self):
        """La que da el final de la primera parte es la que pide la segunda."""
        a = BD["a"].tabla("t_mensajes", BD["a"].n_men)[127]
        self.assertIn("TUR KOS BON", a)
        f = [x for x in BD["b"].ordenes() if x["tabla"] == 25 and x["verbo"] == "TUR"]
        self.assertEqual((f[0]["nombre"], f[0]["que"][0]), ("KOS", ("ADJECT1", [210])))
        self.assertIn(("BON", 210, "adjetivo"), BD["b"].vocabulario())

    def test_los_dibujos(self):
        self.assertEqual([len(d.dibujos()) for d in BD.values()], [60, 57])


class Estancias(unittest.TestCase):
    def test_los_bloques(self):
        """Cada muro tiene un bloque que lo abre y otro que lo cierra, menos el del collar."""
        b = [x for v in bloques.bloques().values() for x in v]
        self.assertEqual({k for _d, _q, k, abre in b if abre}, set(range(10)))
        self.assertTrue({k for _d, _q, k, abre in b if not abre} <= set(range(10)))

    def test_las_tabletas(self):
        self.assertEqual(sorted(bloques.tabletas().values()), [25, 26, 27, 29, 30, 31, 32, 33])


class Mapa(unittest.TestCase):
    def test_estan_todas(self):
        """En el mapa estan todas las localidades que tienen texto, menos el titulo, la muerte y los rotulos (del 45 en adelante, en la segunda parte)."""
        for c, sobra in (("a", {0, 8, 10, 11, 36, 37}), ("b", {0, 7, *range(40, 78)})):
            t = BD[c].tabla("t_localidades", BD[c].n_loc)
            self.assertEqual({n for n in t if t[n].strip()} - sobra - {s["n"] for s in mapa.sitios(c)}, set())

    def test_todo_traducido_y_con_pantalla(self):
        for c in "ab":
            for s in mapa.sitios(c):
                self.assertTrue(s["texto_en"] and s["nombre_en"], (c, s["n"]))
                self.assertTrue(os.path.exists(os.path.join(RAIZ, "docs", "imagenes", "loc_%s_%02d.png" % (c, s["n"]))), (c, s["n"]))

    def test_las_salidas(self):
        """Las salidas del mapa llevan a localidades que estan en el."""
        for c in "ab":
            ns = {s["n"] for s in mapa.sitios(c)}
            self.assertTrue(all(x["a"] in ns for s in mapa.sitios(c) for x in s["salidas"]))


class Entrega(unittest.TestCase):
    def test_sin_restos_de_otros_juegos(self):
        malo = re.compile("phoenix|west ?bank|buggy|quijote|hardest|jabato|fideo|zyanya|elfito|\\bconsol(a|e)\\b", re.I)
        for f in glob.glob(os.path.join(RAIZ, "tools", "*.py")) + glob.glob(os.path.join(RAIZ, "tools", "*.c")) + glob.glob(os.path.join(RAIZ, "src", "*")) + \
                [os.path.join(RAIZ, "Makefile")]:
            with open(f, encoding="utf-8") as h:
                self.assertIsNone(malo.search(h.read()), f)


if __name__ == "__main__":
    unittest.main()
