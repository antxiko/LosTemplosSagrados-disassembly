#!/usr/bin/env python3
"""La prueba de las Estancias, leida de los 67 bytes que la rutina de fuera copia a las marcas 109 a 175 (src/aventura_a.asm): donde va cada tableta y que
hace cada bloque. Uso: bloques.py"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import modulos  # noqa: E402

TABLA, PRIMERA, MURO = 0x3C, 109, 176                            # donde esta en la base de datos, la marca a la que va y la del primer muro
ESTANCIA, LADOS = 24, ("norte", "sur", "este", "oeste")
NOMBRES = "Ik Akbal Kan Chicchan Cimi Manik Lamat Muluc".split()


def marca(n):
    return modulos.crudo("aventura_a")[TABLA + n - PRIMERA]


def tabletas():
    """{nombre: localidad donde se convierte en cuenta}: las marcas 109 a 116."""
    return {q: marca(109 + k) for k, q in enumerate(NOMBRES)}


def bloques():
    """{localidad: [(lado, cual, muro, abre)]}. La marca 117+n lleva cuantos bloques hay en cada pared, dos bits por lado; la 128+n, donde empiezan los suyos.
    Cada uno es el numero de un muro, y con el bit 7, cerrarlo. El muro k esta entre las localidades 24+k y 25+k."""
    r = {}
    for n in range(10):
        c, p, o = marca(117 + n), marca(128 + n), []
        for k, lado in enumerate(LADOS):
            t = c >> 6 - 2 * k & 3
            for i in range(t):
                v = marca(p)
                p += 1
                o.append((lado, "" if t == 1 else ("izquierda", "derecha", "centro")[i], v & 0x7F, v < 128))
        r[ESTANCIA + n] = o
    return r


if __name__ == "__main__":
    print(tabletas())
    for q, v in bloques().items():
        print(q, "; ".join("%s %s: %s %d-%d" % (a, b, "abre" if e else "cierra", 24 + m, 25 + m) for a, b, m, e in v))
