#!/usr/bin/env python3
"""Jugar a Army Moves con las teclas, una vuelta del juego cada vez. Lo usan guiones.py, escenas.py, coteja.py y los tests.

Las direcciones son las del listado (src/variables_a.txt y src/variables_b.txt). Las teclas son las que trae la cinta en 0xDE13:
P derecha, O izquierda, Q arriba, CAPS fuego 1, A abajo, espacio fuego 2, 9 reiniciar y 0 pausa.
"""
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
from maquina import HZ, TECLA, Maquina  # noqa: E402,F401
import basic  # noqa: E402

TECLA["caps"] = 51
JUEGO = {"derecha": "p", "izquierda": "o", "arriba": "q", "abajo": "a", "fuego1": "caps", "fuego2": "espacio", "reiniciar": "9", "pausa": "0"}
SRC = os.path.join(os.path.dirname(AQUI), "src")
BUCLE = {"a": 0x844D, "b": 0x8392}
MENU = {"a": 0x8518, "b": 0x8477}
BUCLE_MENU = {"a": 0x8652, "b": 0x85C5}
ESPERA = 0xD7C7                                                # PAUSE 0: espera una tecla
_FOTO = {}


class Juego(Maquina):
    def __init__(self, cara, donde="menu"):
        super().__init__()
        self.cara = cara
        self.v = {n: a for a, n in basic.variables(os.path.join(SRC, "variables_%s.txt" % cara)).items() if 0xCEA4 <= a < 0xD100}
        self.fin = None
        if (cara, "menu") not in _FOTO:
            self.carga(cara)
            self.hasta_pc(BUCLE_MENU[cara])
            _FOTO[cara, "menu"] = self.guarda()
        self.vuelve(_FOTO[cara, "menu"])
        self.pulsa()
        if donde == "partida":
            self.a_jugar()

    def a_jugar(self):
        if self.cara == "b" and not self.mem[0xDE40]:
            self.da_clave("37215")
        self.pulsa("3")
        self.hasta_pc(BUCLE[self.cara])
        self.pulsa()

    def da_clave(self, texto):
        """La tecla A y el numero, tecla a tecla. True si la da por buena."""
        self.pulsa("a")
        self.hasta_pc(0x8698)
        self.pulsa()
        for c in texto:
            self.teclea(c)
        p = self.hasta_pc(ESPERA, 0x86AE, 0x86E4)
        if p == ESPERA:                                        # menos de cinco cifras: hace falta RETURN
            self.teclea("return", ya=True)
            p = self.hasta_pc(0x86AE, 0x86E4)
        return p == 0x86AE

    def teclea(self, c, ya=False):
        """En el siguiente PAUSE 0: lo suelta todo, y pulsa."""
        if not ya:
            self.hasta_pc(ESPERA)
        self.pulsa()
        self.hasta_pc(0xD7D4)
        if c == "return":
            self.pulsa(63)
        else:                                                  # la tecla que en la tabla 0xD1D0 da ese caracter; el & lo da la del punto
            self.pulsa(bytes(self.mem[0xD1D0:0xD218]).index(c.upper().encode()))
        self.hasta_pc(0xD7DE)
        self.pulsa()

    def __getattr__(self, n):
        v = self.__dict__.get("v")
        if v and n in v:
            return self.mem[v[n]]
        raise AttributeError(n)

    def palabra(self, n):
        return self.w(self.v[n])

    def cambia(self, n, x):
        self.mem[self.v[n]] = x & 255

    def vuelta(self, *teclas):
        """Una vuelta con esas teclas del juego. Devuelve "bucle", "espera" (pide una tecla) o "menu" (se ha acabado)."""
        self.pulsa(*[JUEGO.get(t, t) for t in teclas])
        c = self.cara
        p = self.hasta_pc(BUCLE[c], ESPERA, MENU[c])
        return "bucle" if p == BUCLE[c] else "espera" if p == ESPERA else "menu"

    def pasa_espera(self):
        """Lo suelta todo y pulsa una tecla que no hace nada en el juego. Hasta el bucle, otra espera o el menu."""
        self.pulsa()
        self.hasta_pc(0xD7D4)
        self.pulsa("z")
        self.hasta_pc(0xD7DE)
        self.pulsa()
        p = self.hasta_pc(BUCLE[self.cara], ESPERA, MENU[self.cara])
        return "bucle" if p == BUCLE[self.cara] else "espera" if p == ESPERA else "menu"

    def puntos(self):
        return self.palabra("puntos") * 10


# ------------------------------------------------------------------ las partidas enteras, tecla a tecla

LETRAS = {"D": "derecha", "I": "izquierda", "S": "arriba", "B": "abajo", "F": "fuego1", "G": "fuego2"}


def guion(nombre):
    """Las teclas de cada vuelta. Estan en tools/guiones.json: una palabra por vuelta, una letra por tecla y un punto si no hay ninguna."""
    import json
    with open(os.path.join(AQUI, "guiones.json"), encoding="utf-8") as f:
        return [tuple(LETRAS[c] for c in p if c != ".") for p in json.load(f)[nombre].split()]


def juega(g, nombre, cam=None):
    """Sigue un guion desde donde esta la partida. Cada vez que el juego espera una tecla, se la da. Devuelve en que acaba."""
    r = "bucle"
    for t in guion(nombre):
        r = g.vuelta(*t)
        if cam:
            cam(g)
        while r == "espera":
            r = g.pasa_espera()
            if cam:
                cam(g)
        if r == "menu":
            return r
    return r


def desde_fase(n):
    """La primera parte, jugada con los guiones hasta el principio de la fase n (1-4)."""
    if ("a", n) not in _FOTO:
        if n == 1:
            g = Juego("a", "partida")
        else:
            g = desde_fase(n - 1)
            juega(g, "fase%d" % (n - 1))
        _FOTO["a", n] = g.guarda()
    g = Juego("a")
    g.vuelve(_FOTO["a", n])
    return g


def segunda_parte():
    if ("b", "partida") not in _FOTO:
        g = Juego("b", "partida")
        _FOTO["b", "partida"] = g.guarda()
    g = Juego("b")
    g.vuelve(_FOTO["b", "partida"])
    return g
