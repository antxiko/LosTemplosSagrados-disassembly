#!/usr/bin/env python3
"""Las dos cintas, montadas con lo que sale de ensamblar los listados (carpeta/*.bin), src/cargador_*.bas y src/cinta_*.json. Uso: monta_cintas.py carpeta"""
import hashlib
import json
import os
import struct
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import modulos as M  # noqa: E402

CABECERA, RAPIDO = 0x4B, 0x10       # los bloques de la cinta con datos: los del MSX y los del cargador rapido


def sumas():
    """El sha256 de cada cinta original (src/cintas.sha256)."""
    r = {}
    for ln in M.lee(M.RAIZ, "src", "cintas.sha256").decode("ascii").splitlines():
        h, f = ln.split()
        r[f.strip("*")[-5]] = h
    return r


def bloques(cara):
    """Los bloques de la cinta, tal como los lee la BIOS: cabeceras y ficheros."""
    d = os.path.join(M.W, "cinta_" + cara)
    return [M.lee(d, f) for f in sorted(os.listdir(d)) if f.startswith("block")]


def fichero(d, partes):
    r = b""
    for p in partes:
        r += M.trozo(p, M.lee(d, p.partition(":")[0] + ".bin"))
    return r


def monta(cara, d):
    man = json.loads(M.lee(M.RAIZ, "src", "cinta_%s.json" % cara).decode("utf-8"))
    cuerpos = iter(M.FICHEROS[cara])
    out = bytearray(b"ZXTape!\x1a" + bytes(man["version"]))
    for x in man["blocks"]:
        head = bytes.fromhex(x["head"])
        out.append(x["id"])
        if x["id"] == CABECERA:
            if "pone" in x:
                pay = bytes.fromhex(x["pone"])
            elif x["que"] == "cargador":
                pay = M.lee(M.RAIZ, "src", "cargador_%s.bas" % cara)
            else:
                pay = struct.pack("<HHH", *x["direcciones"]) + fichero(d, next(cuerpos)[1])
            out += struct.pack("<I", len(head) + len(pay)) + head + pay
        elif x["id"] == RAPIDO:
            pay = bytearray(b"\0" + fichero(d, next(cuerpos)[1]))
            suma = 0
            for v in pay:
                suma ^= v
            pay.append(suma)
            out += head + struct.pack("<H", len(pay)) + pay
        else:
            out += head
    return bytes(out)


def prepara():
    """src/cinta_*.json: todo lo de la cinta que no esta en los listados."""
    for c in "ab":
        man = json.loads(M.lee(M.W, "cinta_" + c, "manifest.json").decode("utf-8"))
        for x in man["blocks"]:
            if x["id"] == RAPIDO:
                x["que"] = "rapido"
                x.pop("data")
            if x["id"] != CABECERA:
                continue
            b = M.lee(M.W, "cinta_" + c, x.pop("data"))
            if len(b) == 16:
                x["pone"] = b.hex()
            elif len(b) == 256:
                x["que"] = "cargador"
                with open(os.path.join(M.RAIZ, "src", "cargador_%s.bas" % c), "wb") as f:
                    f.write(b)
            else:
                x["que"], x["direcciones"] = "fichero", list(struct.unpack("<HHH", b[:6]))
        with open(os.path.join(M.RAIZ, "src", "cinta_%s.json" % c), "w", encoding="utf-8", newline="\n") as f:
            json.dump(man, f, indent=1, ensure_ascii=False)
            f.write("\n")


def main():
    if sys.argv[1] == "prepara":
        prepara()
        return 0
    mal = 0
    for c, h in sumas().items():
        t = monta(c, sys.argv[1])
        k = hashlib.sha256(t).hexdigest()
        mal += h != k
        print("  cinta %s: %d bytes  %s  %s" % (c, len(t), k, "IDENTICA a la original" if h == k else "DISTINTA"))
    return mal


if __name__ == "__main__":
    sys.exit(main())
