#!/usr/bin/env python3
"""Hace src/<modulo>.notes con lo escrito a mano (src/*.mano).

  - "= direccion a|b||c" reparte comentarios entre las instrucciones que siguen a esa direccion.
  - "0f1a texto" comenta la instruccion de esa direccion.
  - lo que queda sin comentar y llama a una rutina lleva lo que hace esa rutina; lo que lee o escribe una variable, su nombre (src/variables.txt); lo
    que va con IX, el campo de la ficha de esa parte del programa.
  - las etiquetas de dentro de una rutina se llaman como ella, con un numero.

Uso: anota.py [--repasa modulo]    con --repasa escribe cada comentario al lado de su instruccion
"""
import json
import os
import re
import sys

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
from z80trace import Tracer  # noqa: E402

S, W = os.path.join(RAIZ, "src"), os.path.join(RAIZ, "work")
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import modulos  # noqa: E402

ORG = {m: modulos.org(m) for m in modulos.CODIGO}
PARTES = {"portada_b": ("portada_a",)}
# IX es siempre 0xD167: por encima, las marcas de DAAD; por debajo, las variables del interprete
MARCAS = {0: "la marca 0: a oscuras", 1: "cuantos objetos se llevan", 2: "la marca 2, cuenta atras", 3: "la marca 3, cuenta atras a oscuras", 4: "la marca 4, cuenta atras a oscuras sin luz",
          5: "la marca 5, cuenta atras", 6: "la marca 6, cuenta atras", 7: "la marca 7, cuenta atras", 8: "la marca 8, cuenta atras", 9: "la marca 9, cuenta atras a oscuras",
          10: "la marca 10, cuenta atras a oscuras sin luz", 0x1D: "la marca 29: que se hace con los dibujos", 0x21: "la marca 33: el verbo", 0x22: "la 34: el primer nombre", 0x23: "la 35: su adjetivo",
          0x24: "la 36: el adverbio", 0x25: "la 37: cuantos objetos caben", 0x26: "la 38: la localidad", 0x2B: "la 43: la preposicion", 0x2C: "la 44: el segundo nombre", 0x2D: "la 45: su adjetivo",
          0x30: "la 48: el tiempo para escribir", 0x31: "la 49: como se cuenta", 0x33: "la 51: el ultimo objeto", 0x34: "la 52: la fuerza", 0x35: "la 53: como se listan los objetos",
          0x37: "la 55: lo que pesa", 0x38: "la 56: 128, guarda cosas", 0x39: "la 57: 128, se puede poner", 0x3A: "la 58", 0x3B: "la 59", 0x3C: "la 60: la tecla", 
          -1: "el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras",
          -2: "la frase: bit 0, a otro personaje; 1, hay verbo; 2 y 3, los dos nombres; 4, solo una linea; 5, adverbio",
          -3: "bit 0, hay RAMSAVE; 1, ya hay cifras; 2, texto comprimido; 4, con articulo; 5, en minusculas", -4: "bit 6, sin (mas...); 7, dibujo pedido", -5: "bit 7: el parametro es una marca",
          -6: "la palabra vacia", -7: "las letras que caben en la linea", -10: "la ventana: bit 0, letra alta; 1, sin (mas...); 3, cursor; 4, encima; 5, recien saltada; 6, palabras enteras; 7, linea llena",
          -12: "la columna", -13: "la primera columna", -14: "la primera fila", -15: "las filas", -16: "las columnas", -26: "la ventana que esta puesta"}
DIBUJO = {0: "la orden", 1: "el primer numero", 2: "el segundo", 3: "la trama, o la columna", 4: "la segunda trama, o el color"}
IX = [(0xB000, 0xC31E, MARCAS), (0xC31E, 0xC858, DIBUJO), (0xC858, 0xD167, MARCAS)]
IY = [(0xCE1D, 0xCF60, {3: "lo que ocupa", 4: "y byte alto", 5: "donde va", 6: "y byte alto"}), (0xC31E, 0xC858, {0: "los signos", 1: "cuantos dibujos, uno dentro de otro", 2: "como se pinta"})]
FALLOS = []


class Modulo:
    def __init__(self, m):
        with open(os.path.join(W, m + ".raw"), "rb") as f:
            self.raw = f.read()
        self.org = ORG[m]
        with open(os.path.join(W, m + ".trace.json"), encoding="utf-8") as f:
            self.tr = json.load(f)
        self.t = Tracer(self.raw, self.org)
        self.ins, self.dentro = [], {}
        for k, a, b in self.tr["blocks"]:
            while k == "c" and a < b:
                n = self.t.ilen(a)
                if not n:
                    break
                self.ins.append(a)
                for i in range(n):
                    self.dentro[a + i] = a
                a += n
        self.k = {a: i for i, a in enumerate(self.ins)}

    def b(self, a, i=0):
        return self.raw[a - self.org + i]

    def oper(self, a):
        """La direccion de 16 bits que lleva la instruccion, si lleva."""
        n, op = self.t.ilen(a), self.b(a)
        if n == 3 and op not in (0xDD, 0xFD):
            return self.t.word(a + 1)
        if n == 4 and (op == 0xED or (op in (0xDD, 0xFD) and self.b(a, 1) in (0x21, 0x22, 0x2A))):
            return self.t.word(a + 2)
        return None


def lee(n):
    p = os.path.join(S, n + ".mano")
    if not os.path.exists(p):
        return []
    with open(p, encoding="utf-8") as f:
        return [x.rstrip("\n") for x in f if x.strip() and not x.startswith("#")]


def reparte(lineas, mod, nombre):
    com, resto = {}, []
    for ln in lineas:
        if ln.startswith("= "):
            _i, a, t = ln.split(" ", 2)
            a = int(a, 16)
            if a not in mod.k:
                FALLOS.append("%s: %04X no es el principio de una instruccion: %s" % (nombre, a, ln))
                continue
            for i, c in enumerate(t.split("|")):
                if c.strip():
                    com[mod.ins[mod.k[a] + i]] = c.strip()
        elif re.match(r"[0-9a-f]{4} ", ln):
            a, c = int(ln[:4], 16), ln[5:].strip()
            if a not in mod.k:
                FALLOS.append("%s: no es el principio de una instruccion: %s" % (nombre, ln))
                continue
            if c == "-":                                      # quita el que hubiera
                com.pop(a, None)
                continue
            com[a] = c
        else:
            resto.append(ln)
    return resto + ["C 0x%04x %s" % (a, t) for a, t in sorted(com.items())]


def variables():
    v = {}
    with open(os.path.join(S, "variables.txt"), encoding="utf-8") as f:
        for ln in f:
            if ln.strip() and not ln.startswith("#"):
                a, t = ln.rstrip("\n").split(" ", 1)
                v[int(a, 16)] = t
    return v


def corta(t):
    """La primera frase de lo que hace una rutina, para decirla donde se llama."""
    t = re.split(r"[.:;(]", t)[0].strip()
    return (t[0].lower() + t[1:] if t[1:2].islower() else t) if t else ""


def automatico(m, mod, hechos, va, rutinas, propias):
    out = []
    n16 = lambda a: mod.b(a, 1) | mod.b(a, 2) << 8
    for i, a in enumerate(mod.ins):
        if a in hechos:
            continue
        op, n, c = mod.b(a), mod.t.ilen(a), None
        op2 = mod.b(a, 1) if n > 1 else 0
        sig = mod.ins[i + 1] if i + 1 < len(mod.ins) else a
        v = mod.oper(a)
        salto = op in (0xC3, 0xCD) or (op & 0xC7) in (0xC2, 0xC4)
        relativo = sig + mod.t._s8(op2) if op in (0x18, 0x20, 0x28, 0x30, 0x38) else None
        guarda = op in (0x32, 0x22) or (op == 0xED and op2 in (0x43, 0x53, 0x73)) or (op in (0xDD, 0xFD) and op2 == 0x22)
        if op == 0xCD or op & 0xC7 == 0xC4:
            c = rutinas.get(v)
        elif op == 0xC3 and v in propias:
            c = rutinas.get(v)
        elif relativo is not None and relativo in propias and not (a - 0x60 < relativo <= a):
            c = rutinas.get(relativo)
        elif op == 0xD3 and op2 in (0x98, 0x99, 0xA0, 0xA1, 0xAA):
            c = {0x98: "a la VRAM", 0x99: "la direccion de la VRAM", 0: "el puerto lo pone el arranque", 0xA0: "el registro del PSG", 0xA1: "su valor", 0xAA: "la fila del teclado"}[op2]
        elif op == 0xDB and op2 in (0x98, 0xA2, 0xA9):
            c = {0x98: "lee de la VRAM", 0xA2: "lo que tiene", 0xA9: "sus teclas: 0, pulsada"}[op2]
        elif op in (0xDD, 0xFD) and n >= 3 and op2 not in (0x21, 0x22, 0x2A):
            t = next((t for x, y, t in (IX if op == 0xDD else IY) if x <= a < y), None)
            d = mod.b(a, 2)
            c = t.get(d - 256 if d > 127 else d) if t and m == "interprete" else None
        elif v is not None and not salto and v in va:
            c = ("guarda " if guarda else "") + va[v]
        elif op == 0xED and op2 == 0xB0:
            bc = next((n16(k) for k in reversed(mod.ins[max(0, i - 4):i]) if mod.b(k) == 0x01), None)
            c = "copia %d bytes" % bc if bc else None
        if c:
            out.append("C 0x%04x %s" % (a, c))
    return out


def etiquetas(mod, lineas):
    """Las etiquetas sin nombre: el de la rutina que las precede y un numero."""
    con = {int(x.split()[1], 16): x.split()[2] for x in lineas if x[0] == "L"}
    usados, out, base, n, ent = set(con.values()), [], None, 0, set(mod.tr["entries"])
    for a in mod.ins:
        if a in con:
            base, n = con[a], 0
        elif a in ent and base:
            n += 1
            while "%s_%d" % (base, n) in usados:
                n += 1
            out.append("L 0x%04x %s_%d" % (a, base, n))
            usados.add("%s_%d" % (base, n))
    return out


def main():
    rep = sys.argv[2] if "--repasa" in sys.argv else None
    va = variables()
    for m in ORG:
        mod = Modulo(m)
        L = reparte([x for p in PARTES.get(m, (m,)) for x in lee(p)], mod, m)
        hechos = {int(x.split()[1], 16) for x in L if x[0] == "C"}
        rut = {int(x.split()[1], 16): corta(x.split(" ", 3)[3]) for x in L if x[0] == "L" and len(x.split(" ", 3)) > 3}
        L += automatico(m, mod, hechos, va if m == "interprete" else {}, rut, rut)
        L += etiquetas(mod, L)
        if rep == m:
            com = {int(x.split()[1], 16): x.split(" ", 2)[2] for x in L if x[0] == "C"}
            no = {int(x.split()[1], 16): " ".join(x.split(" ", 3)[2:]) for x in L if x[0] == "L"}
            with open(os.path.join(S, m + ".asm"), encoding="utf-8") as f:
                for ln in f:
                    k = re.match(r"^\t(.*?)\t+;([0-9a-f]{4})", ln)
                    if k:
                        a = int(k.group(2), 16)
                        if a in no:
                            print("--", no[a])
                        print("%s %-26s %s" % (k.group(2), k.group(1).replace("\t", " "), com.get(a, "")))
        elif not rep:
            with open(os.path.join(S, m + ".notes"), "w", encoding="utf-8", newline="\n") as f:
                f.write("# Generado por tools/anota.py a partir de src/*.mano. No se edita.\n" + "\n".join(L) + "\n")
    if FALLOS:
        raise SystemExit("\n".join(FALLOS))


if __name__ == "__main__":
    main()
