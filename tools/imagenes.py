#!/usr/bin/env python3
"""La pantalla de carga, los titulos, la cinta rota y la pantalla de cada localidad, pintados por el propio juego (tools/partida.py): se escribe la localidad
en su marca y se vuelve a empezar el proceso 0. Uso: imagenes.py carpeta"""
import os
import sys

import numpy as np
from PIL import Image

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import modulos  # noqa: E402
import pantalla  # noqa: E402
import partida as P  # noqa: E402

CLAVE = "TUR KOS BON"
ALTO = 120                                                       # la fila del titulo y las 14 del dibujo
SITIOS = {"a": [9, *range(14, 36), 38], "b": [*range(9, 31), 32, 33, 34, 35, 36, 37, 38, 39]}


def empieza(cara, **k):
    j = P.Juego(cara, **k)
    if cara == "b":
        j.orden(CLAVE)
    return j


def lleva(j, m, n):
    """Pone el juego en la localidad n y la describe, hasta que pide una orden o hasta que se acaba la partida."""
    j.g.vuelve(m)
    if j.cara == "a":
        j.pon_marca(97, 1)                                       # ya se ha llegado a las Estancias: sin la presentacion
    else:
        j.pon_marca(181, 2)
        j.pon_marca(182, 1)                                      # en la barca
        j.pon_objeto(2, 254)                                     # con la antorcha encendida
        j.pon_marca(166, 10)
        j.pon_objeto(6, 254)                                     # y el idolo que protege en el Sabke
        if n in (36, 39):                                        # por el agua se va dentro de la barca: es el sitio 1, y la marca 171 dice por donde
            j.pon_marca(171, n)
            n = 1
    j.a(n)
    return j.hasta_linea(sueltas=1 if n == 37 else 0, para=(P.APAGA,))      # en el 37 se acaba: se para antes de que limpie la pantalla


def sacar(j, m, n):
    return lleva(j, m, n).g.indices()[:ALTO].copy()


def guarda(i, f, escala=2):
    pantalla.a_imagen(i, escala).save(f)


def carga():
    """La pantalla de carga: puntos y colores del Spectrum, con las tablas de color del cargador."""
    b, c = modulos.crudo("portada"), modulos.crudo("cargador_a")
    z, at, tinta, papel = b[:0x1800], b[0x1800:], c[0x1F5:], c[0x1FD:]
    r = np.zeros((192, 256), np.uint8)
    for y in range(192):
        for x in range(32):
            p, k = z[(y & 0xC0) << 5 | (y & 7) << 8 | (y & 0x38) << 2 | x], at[(y >> 3) * 32 + x]
            v = tinta[k & 7] | papel[k >> 3 & 7]
            for q in range(8):
                r[y, 8 * x + q] = v >> 4 if p & 0x80 >> q else v & 15
    return r


def main(d):
    os.makedirs(d, exist_ok=True)
    guarda(carga(), os.path.join(d, "carga.png"))
    for c in "ab":
        guarda(P.Juego(c, titulo=1).g.indices(), os.path.join(d, "titulo_%s.png" % c))
        j = empieza(c)
        m = j.g.guarda()
        for n in SITIOS[c]:
            guarda(sacar(j, m, n), os.path.join(d, "loc_%s_%02d.png" % (c, n)))
        if c == "a":
            j.g.vuelve(m)
            j.pon_marca(78, 11)                                  # la barca, con el indio en el agua
            guarda(j.a(9).hasta_linea().g.indices()[:ALTO], os.path.join(d, "tormenta.png"))
    guarda(P.Juego("b", titulo=1, arregla=False).g.indices(), os.path.join(d, "rota_titulo.png"))
    guarda(empieza("b", arregla=False).g.indices(), os.path.join(d, "rota_juego.png"))
    guarda(empieza("b").g.indices(), os.path.join(d, "buena_juego.png"))
    print(len(os.listdir(d)), "imagenes en", d)


if __name__ == "__main__":
    main(sys.argv[1] if len(sys.argv) > 1 else "work/web/imagenes")
