#!/usr/bin/env python3
"""El listado de una base de datos de DAAD, o de sus dibujos: cada byte con su nombre y, al lado, lo que quiere decir. No sabe nada de ningun juego.

  listado_bd.py aventura|dibujos fichero.raw org titulo salida.asm [cabecera de los dibujos]
"""
import sys

import aventura as A

PALABRAS = 8


class Listado:
    def __init__(self, raw, org):
        self.raw, self.org, self.fin = raw, org, org + len(raw)
        self.m = A.memoria([(raw, org)])
        self.visto = bytearray(len(raw))
        self.piezas, self.repetidas = [], []

    def pon(self, a, n, clase, nota="", etiqueta="", titulo=""):
        """Un trozo de n bytes. Si ya esta puesto entero, se apunta como otro nombre del mismo sitio."""
        if n <= 0:
            return
        assert self.org <= a and a + n <= self.fin, (hex(a), n, nota)
        t = self.visto[a - self.org:a - self.org + n]
        if any(t):
            self.repetidas.append((a, nota or etiqueta))
            return
        self.visto[a - self.org:a - self.org + n] = b"\1" * n
        self.piezas.append((a, n, clase, nota, etiqueta, titulo))

    def huecos(self, nombre):
        i = 0
        while i < len(self.visto):
            if self.visto[i]:
                i += 1
                continue
            k = i
            while i < len(self.visto) and not self.visto[i]:
                i += 1
            self.pon(self.org + k, i - k, "b", "", "%s_%04x" % (nombre, self.org + k), "No se ha visto que lo use nadie")

    def escribe(self, titulo, ruta):
        o = ["; " + "=" * 74, "; " + titulo, "; " + "=" * 74, "", "\torg %05xh" % self.org, ""]
        rep = {}
        for a, n in self.repetidas:
            rep.setdefault(a, []).append(n)
        for a, n, c, nota, et, ti in sorted(self.piezas):
            if ti:
                o += ["", "; " + ti]
            if et:
                o.append("DATA_%s:" % et)
            if nota:
                o += ["; " + x for x in nota.split("\n")]
            for x in rep.get(a, []):
                o.append("; y tambien: " + x.replace("\n", " / "))
            b = self.raw[a - self.org:a - self.org + n]
            paso = 16 if c == "b" else 2 * PALABRAS if c == "w" else int(c)
            for i in range(0, n, paso):
                t = b[i:i + paso]
                if c == "w":
                    s = "defw " + ",".join("%05xh" % (t[k] | t[k + 1] << 8) for k in range(0, len(t), 2))
                else:
                    s = "defb " + ",".join("%03xh" % x for x in t)
                o.append("\t%s\t; %04x" % (s, a + i))
        with open(ruta, "w", encoding="utf-8", newline="\n") as f:
            f.write("\n".join(o) + "\n")


def limpio(t):
    return t.replace("\n", " / ")


def corta(t, n=140):
    r, x = [], ""
    for p in limpio(t).split(" "):
        if len(x) + len(p) > n:
            r.append(x)
            x = ""
        x += (" " if x else "") + p
    return "\n".join(r + [x])


def aventura(raw, org):
    L = Listado(raw, org)
    d = A.Daad(L.m, {"base": org})
    p, w = d.p, d.w
    L.pon(org, 1, "b", "version %d de DAAD" % d.v, "cabecera", "===== LA CABECERA =====")
    L.pon(org + 1, 1, "b", "el ordenador (%d, MSX) y el idioma (%d, espaniol)" % (d.maquina, d.idioma))
    L.pon(org + 2, 1, "b", "la palabra vacia, _")
    L.pon(org + 3, 5, "b", "cuantos hay: objetos %d, localidades %d, mensajes %d, mensajes del sistema %d y procesos %d" % (d.n_obj, d.n_loc, d.n_men, d.n_sis, d.n_pro))
    for k, (n, a) in enumerate(p.items()):
        L.pon(org + 8 + 2 * k, 2, "w", "donde esta: " + n.replace("t_", "textos de ").replace("fin", "el final"))
    v = org + 8 + 2 * len(p)
    for k, q in enumerate(("la rutina de la orden EXTERN", "la de la orden SFX", "la de las interrupciones")):
        L.pon(v + 2 * k, 2, "w", "%s: %s" % (q, "0x%04X, aqui mismo" % w(v + 2 * k) if w(v + 2 * k) else "no la trae"), "rutinas_de_fuera" if not k else "")
    L.pon(v + 6, 20, "w", "y sitio para diez direcciones mas, sin usar")
    e = w(v)
    if e:                                                        # la de este juego: copia lo que tiene delante a partir de una marca
        L.pon(v + 26, e - v - 26, "8", "Lo que copia la rutina de fuera a las marcas, desde la 109: los 67 bytes con que arranca el tablero de la prueba", "tablero")
        L.pon(e, p["vocabulario"] - e, "b", "push bc; ex de,hl; ld bc,67; ld hl,DATA_tablero; ldir; pop bc; ret", "rutina_externa", "===== LA RUTINA QUE LLAMA EXTERN: con EXTERN 109, HL trae la marca 109 =====")
    a = p["vocabulario"]
    for i, (v, n, c) in enumerate(d.vocabulario()):
        L.pon(a, 7, "7", "%s: %s %d" % (v, c, n), "vocabulario" if not i else "", "===== EL VOCABULARIO: cinco letras (al reves de bits), numero y clase =====" if not i else "")
        a += 7
    L.pon(a, 1, "b", "fin del vocabulario")
    a = p["letras"]
    L.pon(a, 1, "b", "el primero esta vacio", "trozos", "===== LOS 128 TROZOS DE TEXTO QUE SE REPITEN: el bit 7 marca la ultima letra =====")
    a += 1
    for i, s in enumerate(d.lt):
        t = "".join(d.ESP.get(ord(x), x) if ord(x) != 13 else " / " for x in s)
        L.pon(a, len(s), "b", "%d: \"%s\"" % (128 + i, t))
        a += len(s)
    for tab, n, et, ti in (("t_sistema", d.n_sis, "mensajes_del_sistema", "LOS MENSAJES DEL SISTEMA"), ("t_mensajes", d.n_men, "mensajes", "LOS MENSAJES"),
                           ("t_objetos", d.n_obj, "nombres_de_objetos", "LOS OBJETOS"), ("t_localidades", d.n_loc, "localidades", "LAS LOCALIDADES")):
        L.pon(p[tab], 2 * n, "w", "donde empieza cada uno", et, "===== %s: donde esta cada texto =====" % ti)
        for k in range(n):
            q = w(p[tab] + 2 * k)
            t, f = d.texto(q)
            L.pon(q, f - q, "b", "%s %d: %s" % ({"t_sistema": "sistema", "t_mensajes": "mensaje", "t_objetos": "objeto", "t_localidades": "localidad"}[tab], k, corta(t)),
                  "%s_0" % et if not k else "", "===== %s: los textos, con los bits al reves =====" % ti if not k else "")
    L.pon(p["conexiones"], 2 * d.n_loc, "w", "donde empieza la de cada localidad", "conexiones", "===== LAS CONEXIONES: palabra y localidad =====")
    for k, v in d.conexiones().items():
        L.pon(w(p["conexiones"] + 2 * k), 2 * len(v) + 1, "b", "desde %d: %s" % (k, ", ".join("%s a %d" % x[:2] for x in v) or "nada"))
    ob = d.objetos()
    fin = L.m[p["donde"] + d.n_obj] == 0xFF
    L.pon(p["donde"], d.n_obj + fin, "b", "\n".join("%d %s: %s" % (x["n"], x["nombre"], x["donde"]) for x in ob), "donde_empiezan", "===== DONDE EMPIEZA CADA OBJETO: 252 en ninguna parte, 253 puesto, 254 encima =====")
    L.pon(p["nombres"], 2 * d.n_obj, "2", "", "palabras_de_objetos", "===== EL NOMBRE Y EL ADJETIVO DE CADA OBJETO =====")
    L.pon(p["pesos"], d.n_obj, "b", "", "pesos", "===== LO QUE PESA: bit 6, guarda cosas; bit 7, se puede poner =====")
    if "extra" in p:
        L.pon(p["extra"], 2 * d.n_obj, "2", "\n".join("%d: %s" % (k, ", ".join("la %d" % b for b in range(16) if L.m[p["extra"] + 2 * k] << 8 & 1 << b or L.m[p["extra"] + 2 * k + 1] & 1 << b))
              for k in range(d.n_obj) if L.m[p["extra"] + 2 * k] or L.m[p["extra"] + 2 * k + 1]), "clases_de_objetos", "===== LAS DIECISEIS CLASES DE CADA OBJETO, que pone el autor y mira HASAT (solo en la version 2) =====")
    L.pon(p["procesos"], 2 * d.n_pro, "w", "donde empieza cada uno", "procesos", "===== LOS PROCESOS =====")
    des = d.ordenes()
    for t in range(d.n_pro):
        q = w(p["procesos"] + 2 * t)
        l = [x for x in des if x["tabla"] == t]
        for i, x in enumerate(l):
            L.pon(x["dir"], 4, "4", "%s %s" % (x["verbo"], x["nombre"]), "proceso_%d" % t if not i else "",
                  "----- proceso %d: verbo, nombre y donde estan sus ordenes -----" % t if not i else "")
            L.pon(x["fin"] - sum(1 + d.par[d.nom.index(c)] for c, _a in x["que"]), 1 + sum(1 + d.par[d.nom.index(c)] for c, _a in x["que"]), "b",
                  "%d, %s %s: %s" % (t, x["verbo"], x["nombre"], corta("; ".join((c + " " + ",".join(map(str, a))).strip() for c, a in x["que"]))))
        L.pon(l[-1]["dir"] + 4 if l else q, 2, "b", "fin del proceso %d" % t, "" if l else "proceso_%d" % t)
    if p["fin"] < L.fin:
        L.pon(p["fin"], L.fin - p["fin"], "b", "detras del final: no cuenta", "detras_del_final")
    L.huecos("resto")
    return L


def dibujos(raw, org, cab=0xAFEF):
    L = Listado(raw, org)
    d = A.Daad.__new__(A.Daad)
    d.m, d.pic = L.m, cab
    w = d.w
    n = L.m[cab + 14]
    for k, q in enumerate(("los dibujos", "la tabla de los dibujos", "la de las ventanas", "nada", "la letra", "los colores", "0xFFFF")):
        L.pon(cab + 2 * k, 2, "w", "donde esta: " + q, "cabecera_de_dibujos" if not k else "", "===== LA CABECERA =====" if not k else "")
    L.pon(cab + 14, 1, "b", "cuantos dibujos hay: %d" % n)
    t, v = w(cab + 2), w(cab + 4)
    L.pon(t, 2 * n, "w", "", "tabla_de_dibujos", "===== DONDE EMPIEZA CADA DIBUJO =====")
    L.pon(v, 6 * n, "6", "", "ventanas", "===== LA VENTANA DE CADA DIBUJO, seis bytes =====")
    for k in range(n):
        q = w(t + 2 * k)
        o, f = A.trazos(L.m, q)
        s = " ".join("%s%s%s" % (a, " %d" % b if b else "", " " + ",".join(map(str, c)) if c else "") for a, b, c in o)
        L.pon(q, f - q, "b", corta(s) or "vacio", "dibujo_%d" % k, "----- dibujo %d: %d ordenes -----" % (k, len(o)))
    le = w(cab + 8)
    for k in range((w(cab + 10) - le) // 8):
        L.pon(le + 8 * k, 8, "8", "letra %d%s" % (k, " " + chr(k) if 32 < k < 127 else ""), "letra" if not k else "", "===== LA LETRA: ocho bytes cada una =====" if not k else "")
    L.pon(w(cab + 10), 17, "b", "los dieciseis colores que piden PAPER e INK, detras de un cero", "colores", "===== LOS COLORES =====")
    L.pon(t + 2 * n, 4, "b", "", "fin_de_la_tabla")
    L.huecos("resto")
    return L


def repetido(raw, org):
    L = Listado(raw, org)
    L.pon(org, len(raw), "b", "Los mismos bytes, uno a uno, que hay en 0x3F20 de src/aventura_a.asm: quedaron en la memoria al grabar. No se copia a ninguna parte.", "repetido", "===== UN TROZO REPETIDO DE LA BASE DE DATOS =====")
    return L


def portada(raw, org):
    L = Listado(raw, org)
    L.pon(org, 0x1800, "32", "", "puntos", "===== LOS PUNTOS, en el orden del Spectrum: tres tercios, y en cada uno las ocho lineas de cada fila separadas 256 bytes =====")
    L.pon(org + 0x1800, 0x300, "32", "", "colores", "===== LOS COLORES del Spectrum, 32 por fila =====")
    return L


if __name__ == "__main__":
    que, f, org, tit, sal = sys.argv[1:6]
    with open(f, "rb") as h:
        raw = h.read()
    L = {"aventura": aventura, "dibujos": dibujos, "portada": portada}[que](raw, int(org, 0))
    L.escribe(tit, sal)
    res = [(hex(a), n) for a, n, _c, _t, e, ti in L.piezas if e.startswith("resto")]
    print("%s: %d trozos, %d bytes, %d sin uso conocido en %d sitios %s; repetidos %d" % (sal, len(L.piezas), len(raw), sum(x[1] for x in res), len(res), res[:12], len(L.repetidas)))
