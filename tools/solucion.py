#!/usr/bin/env python3
"""Juega entera la solucion de cada parte (src/solucion_*.txt) y dice, orden a orden, donde esta el jugador y que contesta el juego. Uso: solucion.py a|b [orden desde la que ensenar]
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from partida import Juego  # noqa: E402

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))


def ordenes(cara):
    with open(os.path.join(RAIZ, "src", "solucion_%s.txt" % cara), encoding="utf-8") as f:
        return [x.strip() for x in f if x.strip() and not x.startswith("#")]


def empieza(cara, **k):
    return Juego(cara, **k)


def juega(cara, cada=None, lista=None, **k):
    """[(orden, localidad, texto)]; cada(juego, orden) se llama despues de cada una."""
    j = empieza(cara, **k)
    r = [("", j.marca(38), " ".join(j.texto.split()))]
    for o in lista or ordenes(cara):
        t = j.orden(o)
        r.append((o, j.marca(38), t.rstrip("> ")))
        if cada:
            cada(j, o)
        if j.reinicios or j.apagado:
            break
    return j, r


if __name__ == "__main__":
    sys.stdout.reconfigure(encoding="utf-8")
    d = int(sys.argv[2]) if len(sys.argv) > 2 else 0
    for i, (o, l, t) in enumerate(juega(sys.argv[1])[1]):
        if i >= d:
            print("%3d %-34s [%2d] %s" % (i, o, l, t))
