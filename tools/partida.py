#!/usr/bin/env python3
"""Una aventura de DAAD jugada con texto: se le da una orden y devuelve lo que contesta. Tambien pone el juego en la localidad que se quiera.

Las teclas no se pulsan: cuando el interprete pide una (0xC880 o 0xC88C), se le contesta con ella. Uso: partida.py a|b [orden ...]
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import aventura as A  # noqa: E402
import modulos  # noqa: E402
from maquina import Maquina  # noqa: E402

LETRA, TECLA, TECLA_TIEMPO, PAUSA, EMPIEZA, LINEA_NUEVA, OTRA = 0xCABF, 0xC880, 0xC88C, 0xC89C, 0xB131, 0xCA5A, 0xB05C
GRABA, CARGA, APAGA = 0xCE1D, 0xCE7F, 0xB129                                    # grabar y cargar una partida en la cinta, y el reset
DE_LINEA = (0xC0E6, 0xC0D0)                                      # a donde vuelve la tecla cuando se pide una linea
MARCAS, OBJETOS = 0xD167, 0xD267
ESP = A.Daad.ESP
MSX = {"á": 0xA0, "é": 0x82, "í": 0xA1, "ó": 0xA2, "ú": 0xA3, "ñ": 0xA4, "Ñ": 0xA5}      # las teclas con acento


def base(cara):
    return A.Daad(A.memoria([(modulos.crudo("aventura_" + cara), 0x100), (modulos.crudo("dibujos_" + cara), modulos.org("dibujos_" + cara))]), {})


class Juego:
    """cara "a" o "b". El cargador de la segunda parte pone los dibujos y la letra en 0x77D4, y van en 0x833C: con arregla se ponen en su sitio antes de empezar."""

    def __init__(self, cara, titulo=0, arregla=True):
        self.cara, self.g, self.texto = cara, Maquina().carga(cara), ""
        self.al_pulsar = None                                    # si se pone, se llama cada vez que el juego espera una tecla suelta
        self.reinicios = 0                                       # las veces que ha vuelto al principio
        self.grabada = self.posicion = None                      # lo ultimo que se ha mandado a la cinta, y lo que se lee de ella
        self.apagado = False
        if cara == "b" and arregla:
            self.g.pon(modulos.org("dibujos_b"), modulos.crudo("dibujos_b"))
        self.hasta_linea(titulo)
        self.reinicios = 0

    def marca(self, n):
        return self.g.mem[MARCAS + n]

    def pon_marca(self, n, v):
        self.g.mem[MARCAS + n] = v

    def pon_objeto(self, n, sitio):
        """252, en ninguna parte; 253, puesto; 254, encima. Lleva la cuenta de la marca 1."""
        self.pon_marca(1, self.marca(1) + (sitio == 254) - (self.g.mem[OBJETOS + n] == 254))
        self.g.mem[OBJETOS + n] = sitio

    def _tecla(self, c):
        z = self.g.z
        z.a, z.f = c, z.f & 0xFE | (z.pc == TECLA_TIEMPO)          # con tiempo, el acarreo dice que ha habido tecla
        self._ret()

    def _ret(self):
        z = self.g.z
        z.pc, z.sp = self.g.w(z.sp), z.sp + 2

    def hasta_linea(self, sueltas=0, para=(), tope=400_000_000):
        """Sigue hasta que el juego pide una linea. Contesta con un espacio a cada tecla suelta; con sueltas=n, se para en la numero n."""
        n = 0
        while True:
            p = self.g.hasta_pc(LETRA, TECLA, TECLA_TIEMPO, PAUSA, LINEA_NUEVA, OTRA, GRABA, CARGA, APAGA, *para, tope=tope)
            if p in para:
                return self
            if p == APAGA:                                       # se acaba de verdad: el juego hace un reset
                self.apagado = True
                return self
            if p == LETRA:
                c = self.g.z.a & 0x7F
                self.texto += ESP.get(c, chr(c)) if c >= 16 else ""
            elif p == OTRA:
                self.reinicios += 1
            elif p in (GRABA, CARGA):                            # la cinta de las partidas: los 512 bytes, de golpe
                if p == GRABA:
                    self.grabada = bytes(self.g.mem[MARCAS:MARCAS + 512])
                else:
                    self.g.pon(MARCAS, self.posicion)
                self._ret()
            elif p == LINEA_NUEVA:
                self.texto += "\n"
            elif p == PAUSA:                                     # PAUSE: que no espere
                self._tecla(0)
            elif self.g.w(self.g.z.sp) in DE_LINEA:
                return self
            else:
                n += 1
                if self.al_pulsar:
                    self.al_pulsar(self)
                if n == sueltas:
                    return self
                self.texto += " "
                self._tecla(32)

    def orden(self, t):
        """Escribe la orden y RETURN; devuelve lo que dice el juego."""
        if self.apagado:
            return ""
        for c in t:
            self._tecla(MSX.get(c, ord(c)))
            self.hasta_linea()
        self.texto = ""
        self._tecla(13)
        self.hasta_linea()
        return " ".join(self.texto.split())

    def a(self, localidad, luz=True):
        """Lleva el juego a esa localidad y vuelve a empezar el proceso 0, como las ordenes GOTO y RESTART."""
        g, p = self.g, 68 if self.cara == "a" else 75
        self.pon_marca(38, localidad)
        self.pon_marca(p, 255)                                   # el dibujo que hay puesto: ninguno conocido, para que limpie y pinte
        self.pon_marca(p + 1, 0)                                 # sin tecla que esperar
        if luz:
            self.pon_marca(0, 0)
        g.z.sp, g.z.ix = g.w(0xD0A2), MARCAS
        g.z.pc = EMPIEZA
        self.texto = ""
        return self


if __name__ == "__main__":
    sys.stdout.reconfigure(encoding="utf-8")
    j = Juego(sys.argv[1])
    print("[%d] %s" % (j.marca(38), " ".join(j.texto.split())))
    for o in sys.argv[2:]:
        print("> %s\n[%d] %s" % (o, j.marca(38), ""), end="")
        r = j.orden(o)
        print("\r[%d] %s" % (j.marca(38), r))
