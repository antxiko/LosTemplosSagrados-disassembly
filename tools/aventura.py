#!/usr/bin/env python3
"""Saca la base de datos de una aventura de texto de MSX: textos, localidades, conexiones, objetos, vocabulario, tablas de ordenes y dibujos.

No sabe nada de ningun juego: se le da la memoria (que trozo de que fichero va a que direccion) y el formato. Lee dos:

  basic   la aventura es un programa en BASIC (IF VE%=... THEN A=USR2(mensaje)) con los textos y las palabras aparte. Hay que decirle donde
          empieza cada tabla:  localidades mensajes nombres verbos sitios objetos letreros programa
  daad    base de datos del sistema DAAD, versiones 1 y 2. Basta con la direccion de la cabecera (0x0100 si no se dice): todo lo demas
          sale de ella

  aventura.py FORMATO FICHERO:SALTO:LARGO:DIRECCION [...] [nombre=0xNNNN ...] [--json]
     SALTO y LARGO, en bytes del fichero (LARGO 0: hasta el final). Los nombres son los de arriba; en daad, base= y dibujos= (la cabecera de los
     dibujos, si no esta en 0xAFEF)

Todo lo que devuelve es un diccionario: localidades {n: texto}, mensajes, sistema, objetos [{n, nombre, donde, peso, ...}], vocabulario
[(palabra, numero, clase)], conexiones {n: [(verbo, destino, condicion)]}, ordenes [{tabla, verbo, nombre, que}], dibujos {n: [ordenes]}.
"""
import json
import re
import struct
import sys


def memoria(trozos):
    """[(bytes, direccion)] -> 64 KB."""
    m = bytearray(65536)
    for d, a in trozos:
        m[a:a + len(d)] = d
    return m


# ---------------------------------------------------------------------------------------------------------------- la aventura en BASIC
DIBUJA = {1: ("PAINT", 2), 2: ("LINE", 5), 3: ("LINE-", 3), 4: ("COLOR", 1), 5: ("CIRCLE", 3), 6: ("PSET", 2)}


class EnBasic:
    """Fichas (numero, largo en 2 bytes, texto, 0); palabras (numero, cuantas, largo, palabras con coma detras, 0); todo acaba en 0xFF."""

    def __init__(self, m, d):
        self.m, self.d = m, d

    def fichas(self, p):
        """[(direccion, numero, texto)] y donde acaba."""
        o, m = [], self.m
        while m[p] != 0xFF:
            n = m[p + 1] | m[p + 2] << 8
            o.append((p, m[p], bytes(m[p + 3:p + 3 + n]).decode("latin1")))
            p += n + 4
        return o, p

    def palabras(self, p):
        """[(direccion, numero, [palabras])] y donde acaba."""
        o, m = [], self.m
        while m[p] != 0xFF:
            n = m[p + 2]
            o.append((p, m[p], bytes(m[p + 3:p + 3 + n]).decode("latin1").strip().rstrip(",").split(",")))
            p += n + 4
        return o, p

    def sitios(self):
        p, m = self.d["sitios"], self.m
        return list(m[p:self.d["objetos"]])

    def objetos(self):
        """[(direccion, sitio, objeto, peso)]: sitio 0, todavia no esta en ninguna parte."""
        p, m, o = self.d["objetos"], self.m, []
        while m[p] != 0xFF:
            o.append((p, m[p], m[p + 1], m[p + 2]))
            p += 3
        return o

    def letreros(self):
        """[(direccion, objeto, nombre)]."""
        p, m, o = self.d["letreros"], self.m, []
        while m[p] != 0xFF:
            q = m.index(0, p)
            o.append((p, m[p], bytes(m[p + 1:q]).decode("latin1")))
            p = q + 1
        return o

    def programa(self):
        from basic import lineas
        return lineas(self.m, self.d["programa"])

    def dibujo(self, p):
        """Las ordenes de un dibujo: [(direccion, orden, numeros)]; al final, donde acaba."""
        o, m = [], self.m
        while m[p] != 0xFF:
            nom, n = DIBUJA[m[p]]
            o.append((p, nom, list(m[p + 1:p + 1 + n])))
            p += n + 1
        return o, p

    def reglas(self):
        return Reglas(self).todas()

    def dibujos(self):
        """{sitio: [direcciones]}, de los DATA que elige RESTORE 7100 + sitio."""
        o = {}
        for _a, n, _b, t in self.programa():
            if 7100 < n < 7300 and t.startswith("DATA"):
                v = [int(x.strip()[2:], 16) for x in t[4:].split(",")]
                o[n - 7100] = v[:v.index(255)]
        return o

    def modelo(self):
        r = self.reglas()
        ver = self.palabras(self.d["verbos"])[0]
        nom = self.palabras(self.d["nombres"])[0]
        sitio = {o: s for _p, s, o, _w in self.objetos()}
        con = {}
        for x in r:
            if x["sitio"] and x["va"] and x["verbo"]:
                con.setdefault(x["sitio"], []).append((x["verbo"], x["va"], x["ademas"]))
        dib = {}
        for s, v in self.dibujos().items():
            dib[s] = [(p, [(nm, a) for _d, nm, a in self.dibujo(p)[0]]) for p in v]
        return {"formato": "basic", "localidades": {n: t for _p, n, t in self.fichas(self.d["localidades"])[0]},
                "mensajes": {n: t for _p, n, t in self.fichas(self.d["mensajes"])[0]}, "sistema": {},
                "objetos": [{"n": o, "nombre": t, "donde": sitio.get(o), "peso": {q: w for _p, _s, q, w in self.objetos()}.get(o)} for _p, o, t in self.letreros()],
                "vocabulario": [(w, n, "verbo") for _p, n, v in ver for w in v] + [(w, n, "nombre") for _p, n, v in nom for w in v],
                "conexiones": con, "ordenes": r, "dibujos": dib}


def trocea(t, sep):
    """Parte por sep lo que no este entre comillas ni entre parentesis."""
    o, q, n, i, k = [], False, 0, 0, 0
    while i < len(t):
        c = t[i]
        if c == '"':
            q = not q
        elif not q:
            n += (c == "(") - (c == ")")
            if c == sep and n <= 0:
                o.append(t[k:i])
                k, n = i + 1, 0
        i += 1
    return o + [t[k:]]


class Reglas:
    """Lee las lineas IF ... THEN del programa y dice, en palabras, que mira y que hace cada una."""

    def __init__(self, a):
        self.a = a
        self.ver = {}
        for _p, n, v in a.palabras(a.d["verbos"])[0]:          # si hay una abreviatura de una letra, la palabra que abrevia
            corta = [x for x in v if len(x) == 1]
            self.ver[n] = ([x for x in v if corta and len(x) > 1 and x[0] == corta[0]] or v)[0]
        self.nom = {n: v[0] for _p, n, v in a.palabras(a.d["nombres"])[0]}
        self.obj = {n: t for _p, n, t in a.letreros()}
        self.men = {n: t for _p, n, t in a.fichas(a.d["mensajes"])[0]}
        self.sitios = set(a.sitios())

    def termino(self, t, e):
        """Una comparacion suelta."""
        t = t.strip("() ")
        x = re.match(r"(VE|N1|AD|RO|C5)%([=<>])(OB%|O%|\d+)$", t)
        if x:
            v, op, n = x.groups()
            if v == "RO":
                return "sitio %s %s" % (op, n)
            if not n.isdigit():
                return "la palabra es esa"
            n = int(n)
            if v == "C5":
                return "ingredientes = %d" % n
            if op != "=":
                return "%s %s %d" % ({"VE": "verbo", "N1": "nombre", "AD": "ultima palabra"}[v], op, n)
            return (self.ver if v == "VE" else self.nom).get(n, "%s %d" % (v, n)) if v != "AD" else "la ultima palabra es " + self.nom.get(n, str(n))
        x = re.match(r"([A-Z]\d?)%(?:([=>])(\d))?$", t)
        if x:
            v, op, n = x.groups()
            q = e.get(v, v + "%")
            return ("no " if op == "=" and n == "0" else "") + q
        x = re.match(r"PEEK\((&H[0-9A-F]+|FU%)\)=(\d+)$", t)
        return "contador %s = %s" % (x.group(1), x.group(2)) if x else t

    def condicion(self, t, e):
        p = [x for x in re.split(r"(AND|OR|XOR)", t.replace(" ", "")) if x]
        s = []
        for x in p:
            if x in ("AND", "OR", "XOR"):
                s.append({"AND": " y ", "OR": " o ", "XOR": " xor "}[x])
            else:
                a, b = x.count("(") - x.count("PEEK("), x.count(")") - x.count("PEEK(")
                s.append("(" * a + self.termino(x if "PEEK" in x else x.strip("()"), e) + ")" * b)
        return "".join(s)

    def hace(self, partes, e):
        """Las ordenes que siguen a un THEN (o sueltas): lista de frases, y a que sitio se va."""
        o, va = [], None
        for t in partes:
            t = t.strip()
            c = t.replace(" ", "")
            x = re.match(r"M%=(\d+)$", c)
            if x:
                e["m"] = int(x.group(1))
                continue
            x = re.match(r"OB%=(\d+)$", c)
            if x:
                e["ob"] = int(x.group(1))
                continue
            x = re.match(r"RD%=(\d+)$", c)
            if x:
                e["rd"] = int(x.group(1))
                continue
            x = re.match(r"([A-Z]\d)%=([A-Z]\d?)%$", c)
            if x:
                e[x.group(1)] = e.get(x.group(2), x.group(2) + "%")
                continue
            ob = self.obj.get(e.get("ob"), "el objeto")
            if c == "GOSUB93":
                e["M"], e["A"] = "marca %s" % e.get("m"), "resto"
            elif c == "GOSUB97":
                e["H"] = "aqui hay " + ob
            elif c == "GOSUB98":
                e["A"] = "tienes o ves " + ob
            elif c == "GOSUB99":
                e["C"] = "llevas " + ob
            elif c in ("GOSUB94", "GOSUB95"):
                o.append("%s la marca %d" % ("pone" if c[-1] == "4" else "quita", e.get("m", -1)))
            elif c == "GOSUB77":
                o.append("%s pasa a %s" % (ob, "ninguna parte" if e.get("rd") == 0 else "el sitio %s" % e.get("rd", "?")))
            elif c == "GOSUB96":
                o.append("espera")
            elif re.match(r"HA%=\d+$", c):
                va = int(c[4:])
                o.append("va al sitio %d" % va)
            elif re.match(r"A=USR2\(\d+", c):
                n = int(re.match(r"A=USR2\((\d+)", c).group(1))
                o.append("dice el mensaje %d <<%s>>" % (n, self.men.get(n, "")))
            elif re.match(r"HA?=USR7\(|A=USR7\(", c):
                o.append("dice la descripcion del sitio %s" % c[c.index("(") + 1:-1])
            elif re.match(r"A=USR3\(\d+\)", c):
                o.append("coge " + self.obj.get(int(c[7:-1]), c[7:-1]))
            elif re.match(r"A=USR4\(\d+\)", c):
                o.append("deja " + self.obj.get(int(c[7:-1]), c[7:-1]))
            elif c in ("GOTO36", "GOTO80", "GOTO39"):
                pass
            elif c == "GOTO92":
                o.append("se acaba la partida")
            elif c.startswith("POKE") and "+1" in c:
                o.append("suma uno al contador " + re.search(r"&H[0-9A-F]+|FU%", c).group())
            elif c.startswith("POKE") and c.endswith(",0"):
                o.append("pone a cero " + re.search(r"&H[0-9A-F]+", c).group())
            else:
                o.append(t)
        return o, va

    def todas(self):
        r, e, grupo = [], {}, None
        for dirc, n, _b, t in self.a.programa():
            s = n // 100
            g = s if (s in self.sitios and s < 90 and 100 <= n < 5000 or s == 60 and s in self.sitios and n < 6100) else ("todos" if n >= 5000 else None)
            if n < 100 or t.startswith("DATA") or n >= 7000:
                continue
            if g != grupo:
                e, grupo = {}, g
            partes = trocea(t, ":")
            antes, k = [], 0
            while k < len(partes) and not partes[k].replace(" ", "").startswith("IF"):
                antes.append(partes[k])
                k += 1
            h0, _v = self.hace(antes, e)
            if k == len(partes):
                continue
            x = re.match(r"\s*IF(.*?)THEN\s*:?(.*)$", ":".join(partes[k:]), re.S)
            cond, resto = x.group(1), x.group(2)
            si = trocea(resto.split("ELSE")[0], ":")
            e2 = dict(e)
            h, va = self.hace([y for y in si if y.strip()], e2)
            c = cond.replace(" ", "")
            vs = [int(y) for y in re.findall(r"VE%=(\d+)", c)]
            ns = [int(y) for y in re.findall(r"N1%=(\d+)", c)]
            puro = self.condicion(cond, e)
            sin = [y for y in re.split(r"AND", re.sub(r"\(VE%.*?\)", "", c)) if y and "VE%" not in y]
            r.append({"linea": n, "dir": dirc, "sitio": g if isinstance(g, int) else None, "verbos": vs, "nombres": ns, "si": puro, "hace": h0 + h, "va": va,
                      "verbo": [self.ver.get(v, v) for v in vs], "ademas": " y ".join(self.termino(y, e) for y in sin), "texto": t})
        return r


# ---------------------------------------------------------------------------------------------------------------------------------- DAAD
# nombre y cuantos parametros lleva cada orden (condact); la 2 es la version 2 si cambia
CONDACT = """AT 1,NOTAT 1,ATGT 1,ATLT 1,PRESENT 1,ABSENT 1,WORN 1,NOTWORN 1,CARRIED 1,NOTCARR 1,CHANCE 1,ZERO 1,NOTZERO 1,EQ 2,GT 2,LT 2,ADJECT1 1,ADVERB 1,SFX 2,
DESC 0/1,QUIT 0,END 0,DONE 0,OK 0,ANYKEY 0,SAVE 0/1,LOAD 0/1,DPRINT 1,DISPLAY 1,CLS 0,DROPALL 0,AUTOG 0,AUTOD 0,AUTOW 0,AUTOR 0,PAUSE 1,SYNONYM 2,GOTO 1,
MESSAGE 1,REMOVE 1,GET 1,DROP 1,WEAR 1,DESTROY 1,CREATE 1,SWAP 2,PLACE 2,SET 1,CLEAR 1,PLUS 2,MINUS 2,LET 2,NEWLINE 0,PRINT 1,SYSMESS 1,ISAT 2,SETCO 1,SPACE 0,
HASAT 1,HASNAT 1,LISTOBJ 0,EXTERN 2,RAMSAVE 0,RAMLOAD 1,BEEP 2,PAPER 1,INK 1,BORDER 1,PREP 1,NOUN2 1,ADJECT2 1,ADD 2,SUB 2,PARSE 0/1,LISTAT 1,PROCESS 1,SAME 2,
MES 1,WINDOW 1,NOTEQ 2,NOTSAME 2,MODE 1,WINAT 2,TIME 2,PICTURE 1,DOALL 1,MOUSE 1,GFX 2,ISNOTAT 2,WEIGH 2,PUTIN 2,TAKEOUT 2,NEWTEXT 0,ABILITY 2,WEIGHT 1,RANDOM 1,
INPUT 2,SAVEAT 0,BACKAT 0,PRINTAT 2,WHATO 0,CALL 2,PUTO 1,NOTDONE 0,AUTOP 1,AUTOT 1,MOVE 1,WINSIZE 2,REDO 0,CENTRE 0,EXIT 1,INKEY 0,BIGGER 2,SMALLER 2,ISDONE 0,
ISNDONE 0,SKIP 1,RESTART 0,TAB 1,COPYOF 2,c120 0,COPYOO 2,c122 0,COPYFO 2,c124 0,COPYFF 2,COPYBF 2,RESET 0""".replace("\n", "").split(",")
# lo que cambia en la version 1, leido en el propio interprete (la tabla de 109 rutinas): orden: (nombre, parametros)
VERSION_1 = {27: ("TURNS", 0), 28: ("SCORE", 0), 36: ("TIMEOUT", 0), 56: ("COPYOF", 2), 57: ("COPYOO", 2), 58: ("COPYFO", 2), 59: ("COPYFF", 2), 61: ("EXTERN", 1),
             64: ("BEEP", 1), 78: ("WINDOW", 1), 86: ("PROMPT", 1), 87: ("GRAPHIC", 2), 101: ("RESET", 1)}
# y en la 2, leido en el interprete de MSX (la tabla de 128): EXTERN y BEEP se saltan un solo parametro, y la 86 y la 87 son las de la version 1
VERSION_2 = {61: ("EXTERN", 2), 64: ("BEEP", 2), 86: ("MOUSE", 2), 87: ("GFX", 2)}
CLASES = {0: "verbo", 1: "adverbio", 2: "nombre", 3: "adjetivo", 4: "preposicion", 5: "conjuncion", 6: "pronombre"}
DONDE = {252: "en ninguna parte", 253: "puesto", 254: "encima", 255: "aqui"}


class Daad:
    def __init__(self, m, d):
        self.m, self.b = m, d.get("base", 0x100)
        self.pic = d.get("dibujos")
        b = self.b
        self.v = m[b]
        if self.v not in (1, 2) or m[b + 2] != 0x5F:
            raise ValueError("en 0x%04X no hay una base de datos de DAAD" % b)
        self.maquina, self.idioma = m[b + 1] >> 4, m[b + 1] & 15
        self.n_obj, self.n_loc, self.n_men, self.n_sis, self.n_pro = m[b + 3:b + 8]
        campos = "letras procesos t_objetos t_localidades t_mensajes t_sistema conexiones vocabulario donde nombres pesos".split()
        if self.v == 2:
            campos.append("extra")
        self.p = dict(zip(campos + ["fin"], struct.unpack_from("<%dH" % (len(campos) + 1), m, b + 8)))
        self.par = [[int(x) for x in c.split()[1].split("/")][-1 if self.v == 2 else 0] for c in CONDACT]
        self.nom = [c.split()[0] for c in CONDACT]
        for k, (n, q) in (VERSION_1 if self.v == 1 else VERSION_2).items():
            self.nom[k], self.par[k] = n, q
        self.trozos_de_texto()

    def w(self, a):
        return self.m[a] | self.m[a + 1] << 8

    def trozos_de_texto(self):
        """Las letras repetidas que se guardan una vez: 128 trozos; el bit 7 marca la ultima letra. Direccion 0: el texto va sin comprimir."""
        self.lt = []
        p = self.p["letras"]
        if p:
            p += 1                                             # el primero esta vacio
            for _k in range(128):
                s = ""
                while True:
                    c = self.m[p]
                    p += 1
                    s += chr(c & 127)
                    if c & 128:
                        break
                self.lt.append(s)

    ESP = dict(zip(range(16, 32), ["ª", "¡", "¿", "«", "»", "á", "é", "í", "ó", "ú", "ñ", "Ñ", "ç", "Ç", "ü", "Ü"]))

    def texto(self, p):
        s = ""
        while True:
            c = self.m[p] ^ 0xFF
            p += 1
            if c == 10:                                        # el final
                return s, p
            if c & 128 and self.lt:
                s += "".join(self.ESP.get(ord(x), x) if ord(x) != 13 else "\n" for x in self.lt[c & 127])
            elif c == 13:
                s += "\n"
            else:
                s += self.ESP.get(c, chr(c)) if c >= 16 else "{%d}" % c

    def tabla(self, cual, n):
        return {k: self.texto(self.w(self.p[cual] + 2 * k))[0] for k in range(n)}

    def vocabulario(self):
        """Fichas de 7: cinco letras con XOR 0xFF, numero y clase."""
        p, o = self.p["vocabulario"], []
        while self.m[p]:
            o.append(("".join(self.ESP.get(c ^ 255, chr(c ^ 255)) for c in self.m[p:p + 5]).strip(), self.m[p + 5], CLASES.get(self.m[p + 6], self.m[p + 6])))
            p += 7
        return o

    def palabra(self, n, *clases):
        if n == 255:
            return "_"
        if not hasattr(self, "_voc"):
            self._voc = {}
            for w, k, c in self.vocabulario():
                self._voc.setdefault((c, k), w)
        for c in clases:
            if (c, n) in self._voc:
                return self._voc[c, n]
        return str(n)

    def conexiones(self):
        o = {}
        for k in range(self.n_loc):
            p = self.w(self.p["conexiones"] + 2 * k)
            o[k] = []
            while self.m[p] != 0xFF:
                o[k].append((self.palabra(self.m[p], "verbo", "nombre"), self.m[p + 1], ""))
                p += 2
        return o

    def objetos(self):
        nom, o = self.tabla("t_objetos", self.n_obj), []
        for k in range(self.n_obj):
            w = self.m[self.p["pesos"] + k]
            d = self.m[self.p["donde"] + k]
            n, a = self.m[self.p["nombres"] + 2 * k], self.m[self.p["nombres"] + 2 * k + 1]
            o.append({"n": k, "nombre": nom[k], "donde": DONDE.get(d, d), "peso": w & 63, "guarda_cosas": bool(w & 64), "se_pone": bool(w & 128),
                      "palabra": self.palabra(n, "nombre"), "adjetivo": self.palabra(a, "adjetivo")})
        return o

    def ordenes(self):
        """Todas las tablas: [{tabla, verbo, nombre, que: [(orden, parametros)]}]. self.mal, las que no acaban bien."""
        o, self.mal = [], []
        for t in range(self.n_pro):
            p = self.w(self.p["procesos"] + 2 * t)
            while self.m[p]:
                v, n, q = self.m[p], self.m[p + 1], self.w(p + 2)
                que = []
                while self.m[q] != 0xFF:
                    c = self.m[q]
                    k, ind = c & 127, c >> 7
                    a = list(self.m[q + 1:q + 1 + self.par[k]])
                    que.append((self.nom[k], ["@%d" % a[0]] + a[1:] if ind and a else a))
                    q += 1 + self.par[k]
                    if len(que) > 200 or k in (120, 122, 124):
                        self.mal.append((t, p))
                        break
                o.append({"tabla": t, "dir": p, "verbo": self.palabra(v, "verbo", "nombre"), "nombre": self.palabra(n, "nombre"), "que": que, "fin": q})
                p += 4
        return o

    def dibujos(self):
        """Los dibujos de lineas (los mismos que hace el PAW en el Spectrum), si estan en la memoria. En el MSX tienen su cabecera en 0xAFEF (o en
        dibujos=): donde empieza el primero, su tabla de direcciones, la de ventanas (seis bytes por dibujo) y, en +14, cuantos hay. Los que no son
        de una localidad son trozos que otros llaman con GOSUB."""
        c = self.pic or 0xAFEF
        t = self.w(c + 2)
        if not t or self.w(t) != self.w(c):
            return {}
        v = self.w(c + 4)
        return {k: [("VENTANA", 0, list(self.m[v + 6 * k:v + 6 * k + 6]))] + trazos(self.m, self.w(t + 2 * k))[0] for k in range(self.m[c + 14])}

    def modelo(self):
        return {"formato": "daad %d" % self.v, "localidades": self.tabla("t_localidades", self.n_loc), "mensajes": self.tabla("t_mensajes", self.n_men),
                "sistema": self.tabla("t_sistema", self.n_sis), "objetos": self.objetos(), "vocabulario": self.vocabulario(), "conexiones": self.conexiones(),
                "ordenes": self.ordenes(), "dibujos": self.dibujos()}


def trazos(m, p):
    """Un dibujo de DAAD: ordenes en los tres bits bajos; en LINE y FILL los bits 6 y 7 son los signos. FILL lleva una trama con el bit 5 y dos
    con el 4. Acaba con la 7."""
    o = []
    while True:
        c = m[p]
        k = c & 7
        if k == 7:
            return o, p + 1
        n = {0: 2, 1: 2, 2: 3 if c & 0x20 else 4 if c & 0x10 else 2, 3: 1, 4: 3, 5: 0, 6: 0}[k]
        a = list(m[p + 1:p + 1 + n])
        if k in (1, 2) or k == 0 and c & 0xC0:
            a[0], a[1] = -a[0] if c & 0x40 else a[0], -a[1] if c & 0x80 else a[1]
        o.append((("PLOT", "LINE", "FILL", "GOSUB", "TEXT", "PAPER", "INK")[k], (c >> 3) & 31 if k > 2 else (c >> 3) & 7, a))
        p += n + 1


FORMATOS = {"basic": EnBasic, "daad": Daad}


def abre(formato, trozos, **d):
    return FORMATOS[formato](memoria(trozos), d)


def escribe(x, f=sys.stdout):
    """El modelo, en texto para leerlo."""
    def di(*a):
        print(*a, file=f)
    di("FORMATO", x["formato"])
    for k in ("localidades", "mensajes", "sistema"):
        di("\n== %s: %d" % (k.upper(), len(x[k])))
        for n, t in x[k].items():
            di("%4d  %s" % (n, t.replace("\n", "\n      ")))
    di("\n== OBJETOS: %d" % len(x["objetos"]))
    for o in x["objetos"]:
        di("  ", "  ".join("%s=%s" % i for i in o.items()))
    di("\n== VOCABULARIO: %d palabras" % len(x["vocabulario"]))
    g = {}
    for w, n, c in x["vocabulario"]:
        g.setdefault((c, n), []).append(w)
    for (c, n), v in sorted(g.items(), key=str):
        di("  %-10s %3d  %s" % (c, n, " ".join(v)))
    di("\n== CONEXIONES")
    for n, v in x["conexiones"].items():
        di("%4d  %s" % (n, "; ".join("%s -> %s%s" % ("/".join(a) if isinstance(a, list) else a, b, " (si %s)" % c if c else "") for a, b, c in v)))
    di("\n== ORDENES: %d" % len(x["ordenes"]))
    for o in x["ordenes"]:
        if "linea" in o:
            di("  %5d [%s] si %s: %s" % (o["linea"], o["sitio"] or "en todas", o["si"], "; ".join(o["hace"])))
        else:
            di("  %d %-6s %-6s %s" % (o["tabla"], o["verbo"], o["nombre"], " ".join("%s %s;" % (a, " ".join(map(str, b))) for a, b in o["que"])))
    di("\n== DIBUJOS: %d" % len(x["dibujos"]))
    for n, v in x["dibujos"].items():
        di("%4d  %s" % (n, "%d ordenes" % len(v) if x["formato"] != "basic" else ", ".join("0x%04X (%d ordenes)" % (p, len(o)) for p, o in v)))


def main():
    formato, trozos, d = sys.argv[1], [], {}
    for a in sys.argv[2:]:
        x = re.match(r"(.+):(\w+):(\w+):(\w+)$", a)
        if x and "=" not in a:
            with open(x.group(1), "rb") as f:
                b = f.read()
            s, n, p = (int(v, 0) for v in x.groups()[1:])
            trozos.append((b[s:s + n] if n else b[s:], p))
        elif "=" in a:
            k, v = a.split("=")
            d[k] = int(v, 0)
    x = abre(formato, trozos, **d).modelo()
    sys.stdout.reconfigure(encoding="utf-8")
    if "--json" in sys.argv:
        json.dump(x, sys.stdout, ensure_ascii=False, indent=1)
    else:
        escribe(x)


if __name__ == "__main__":
    main()
