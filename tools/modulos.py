#!/usr/bin/env python3
"""Que trozo de la cinta es cada listado, y donde se ejecuta o se usa.

Cada cara son un cargador en BASIC, un BIN con el cargador rapido y cuatro bloques a la velocidad y con el formato del Spectrum: la pantalla, la base de datos,
los dibujos y el interprete. No llevan direccion: la pone el cargador.
"""
import os

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
W = os.path.join(RAIZ, "work")
RAPIDO = "_raw_10"
# listado: (cara, [(fichero, desde, cuantos bytes)...], direccion donde se usa, que es)
MODULOS = {
    "cargador_a": ("a", [("07_loader", 0, 0x205)], 0xD500, "el cargador rapido de la primera parte"),
    "cargador_b": ("b", [("07_loader", 0, 0x205)], 0xD500, "el cargador rapido de la segunda parte"),
    "ranuras": ("a", [("07_loader", 0x205, 0x9C)], 0x9000, "busca donde esta la RAM; el cargador lo copia aqui"),
    "interprete": ("a", [("11_raw_10", 0, 0x2167)], 0xB000, "el interprete DAAD, igual en las dos partes"),
    "portada": ("a", [("08_raw_10", 0, 0x1B00)], 0x4000, "la pantalla de carga, como en el Spectrum"),
    "aventura_a": ("a", [("09_raw_10", 0, 0x5C35)], 0x0100, "la base de datos de la primera parte"),
    "aventura_b": ("b", [("13_raw_10", 0, 0x5647)], 0x0100, "la base de datos de la segunda parte"),
    "dibujos_a": ("a", [("10_raw_10", 0, 0x382C)], 0x77D4, "los dibujos de la primera parte"),
    "dibujos_b": ("b", [("14_raw_10", 0, 0x2CC4)], 0x833C, "los dibujos de la segunda parte"),
}
DATOS = [m for m in MODULOS if m.split("_")[0] in ("aventura", "dibujos", "portada")]
CODIGO = [m for m in MODULOS if m not in DATOS]
# cada fichero de cada cara, con los listados que lo hacen (con :n, el trozo n del listado)
FICHEROS = {
    "a": [("07_loader", ["cargador_a", "ranuras"]), ("08_raw_10", ["portada"]), ("09_raw_10", ["aventura_a"]), ("10_raw_10", ["dibujos_a"]), ("11_raw_10", ["interprete"])],
    "b": [("07_loader", ["cargador_b", "ranuras"]), ("12_raw_10", ["portada"]), ("13_raw_10", ["aventura_b"]), ("14_raw_10", ["dibujos_b"]), ("15_raw_10", ["interprete"])]}
# el cargador de la segunda parte pone los dibujos en la direccion de los de la primera
MAL_PUESTO = 0x77D4


def lee(*p):
    with open(os.path.join(*p), "rb") as f:
        return f.read()


def cuerpo(cara, f):
    """Sin las direcciones del BIN; en los bloques rapidos, sin el cero de delante ni la suma de comprobacion de detras."""
    b = lee(W, "cinta_" + cara, f + ".bin")
    return b[1:-1] if RAPIDO in f else b[6:]


def crudo(m):
    c, t, _o, _q = MODULOS[m]
    return b"".join(cuerpo(c, f)[d:d + n] for f, d, n in t)


def trozo(p, b):
    """De los bytes b del listado p ("nombre" o "nombre:n"), los que van en ese fichero."""
    m, _s, k = p.partition(":")
    if not k:
        return b
    ns = [n for _f, _d, n in MODULOS[m][1]]
    d = sum(ns[:int(k)])
    return b[d:d + ns[int(k)]]


def org(m):
    return MODULOS[m][2]


def tam(m):
    return sum(n for _f, _d, n in MODULOS[m][1])


if __name__ == "__main__":
    import sys
    if sys.argv[1] == "prepara":
        for c, fs in FICHEROS.items():                             # entre todos los listados, los ficheros enteros
            for f, ps in fs:
                assert b"".join(trozo(p, crudo(p.partition(":")[0])) for p in ps) == cuerpo(c, f), (c, f)
        for m in MODULOS:
            b = crudo(m)
            assert len(b) == tam(m), (m, len(b), tam(m))
            with open(os.path.join(W, m + ".raw"), "wb") as f:
                f.write(b)
    elif sys.argv[1] == "org":
        print("0x%04X" % org(sys.argv[2]))
    elif sys.argv[1] == "tam":
        print(tam(sys.argv[2]))
    elif sys.argv[1] == "titulo":
        print("LOS TEMPLOS SAGRADOS - MSX (Dinamic) - " + MODULOS[sys.argv[2]][3])
