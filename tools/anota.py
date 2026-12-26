#!/usr/bin/env python3
"""Hace src/<modulo>.notes: lo escrito a mano (src/*.mano) y, en los programas, las sentencias que saca tools/basic.py.

En los programas cada sentencia va en la instruccion que la remata, y las que cargan una variable llevan su nombre.
"""
import json
import os
import re
import sys

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import basic  # noqa: E402
from modulos import MODULOS  # noqa: E402
from z80trace import Tracer  # noqa: E402

S, W = os.path.join(RAIZ, "src"), os.path.join(RAIZ, "work")
MANO = {"pantalla": ["pantalla", "biblioteca"], "traslado": ["traslado"], "datos_a": ["datos_a"], "datos_b": ["datos_b"],
        "motor_a": ["motor", "biblioteca", "motor_a"], "motor_b": ["motor", "biblioteca", "motor_b"],
        "programa_a": ["programa_a"], "programa_b": ["programa_b"]}


def lee(n):
    with open(os.path.join(S, n + ".mano"), encoding="utf-8") as f:
        return [x.rstrip("\n") for x in f if x.strip() and not x.startswith("#")]


def tabla(m, lineas):
    """Las sentencias del programa como comentarios C, menos donde ya hay uno a mano."""
    c = m[-1]
    et = {}
    for f in ("programa_" + c, "motor", "biblioteca", "motor_" + c, "datos_" + c):
        for ln in lee(f):
            p = ln.split()
            if p[0] == "L":
                et[int(p[1], 0)] = p[2]
    va = basic.variables(os.path.join(S, "variables_%s.txt" % c))
    raw = open(os.path.join(W, m + ".raw"), "rb").read()
    org = MODULOS[m][4]
    tr = json.load(open(os.path.join(W, m + ".trace.json")))
    b = basic.Basic(raw, org, tr, va, et)
    hechos = {int(x.split()[1], 0) for x in lineas if x[0] == "C"}
    out, puestos = [], set()
    for _ini, pc, t in b.sentencias():
        t = re.sub(r"\[([0-9A-F]{4})\]", r"(0x\1)", t)
        if pc not in hechos:
            out.append("C 0x%04x %s" % (pc, t))
            puestos.add(pc)
    t = Tracer(raw, org)
    for a in sorted(b.starts):
        op = raw[a - org]
        v = None
        if op in (0x3A, 0x2A, 0x21, 0x01):
            v = t.word(a + 1)
        elif op == 0xED and raw[a - org + 1] in (0x4B, 0x5B):
            v = t.word(a + 2)
        if v in va and v >= 0x4000 and a not in hechos and a not in puestos:
            out.append("C 0x%04x %s" % (a, va[v]))
    return out


PARAMS = {0xD098: "Y (o el valor)", 0xD099: "X", 0xD09A: "el puntero", 0xD09C: "0xFFFF: ninguna", 0xD09E: "la ficha", 0xD0A0: "alto", 0xD0A2: "ancho",
          0x4102: "fila del cursor", 0x4103: "columna del cursor", 0x4104: "las filas del teclado", 0x410F: "numero de la tecla",
          0x4110: "su letra", 0x4111: "cuadros", 0x4113: "tercer byte de los cuadros", 0x4114: "la semilla", 0x411A: "el resto",
          0x411C: "la rutina que decide", 0x411E: "cifras que caben, o 0xC9 al imprimir", 0x411F: "la base", 0x4121: "que mando",
          0x4122: "hay signo menos", 0x4123: "con que tecla acabo", 0x4146: "las cifras tecleadas"}


def nombres(m, lineas):
    """En el motor y la biblioteca: a que variable va cada ld con direccion, y que instruccion se escribe cuando cae dentro del codigo."""
    raw = open(os.path.join(W, m + ".raw"), "rb").read()
    org = MODULOS[m][4]
    tr = json.load(open(os.path.join(W, m + ".trace.json")))
    t = Tracer(raw, org)
    va = dict(PARAMS)
    for ln in lineas:
        p = ln.split(None, 4)
        if p[0] == "D":
            va[int(p[1], 0)] = p[3]
    ini, de = [], {}
    for k, a, b in tr["blocks"]:
        while k == "c" and a < b:
            n = t.ilen(a)
            if not n:
                break
            ini.append(a)
            for i in range(n):
                de[a + i] = a
            a += n
    hechos = {int(x.split()[1], 0) for x in lineas if x[0] == "C"}
    out = []
    for a in ini:
        op = raw[a - org]
        v = None
        if op in (0x3A, 0x2A, 0x32, 0x22, 0x21, 0x01, 0x11):
            v = t.word(a + 1)
        elif op == 0xED and raw[a - org + 1] in (0x4B, 0x5B, 0x43, 0x53):
            v = t.word(a + 2)
        elif op in (0xDD, 0xFD) and raw[a - org + 1] in (0x21, 0x2A, 0x22):
            v = t.word(a + 2)
        if v is None or a in hechos:
            continue
        guarda = op in (0x32, 0x22) or (op == 0xED and raw[a - org + 1] in (0x43, 0x53)) or (op in (0xDD, 0xFD) and raw[a - org + 1] == 0x22)
        if v in va and v >= 0x4000:
            out.append("C 0x%04x %s%s" % (a, "a " if guarda else "", va[v]))
        elif v in de and guarda:
            out.append("C 0x%04x escribe dentro de la instruccion de 0x%04X" % (a, de[v]))
    return out


def textos(m):
    """Los textos que van detras de cada PRINT."""
    raw = open(os.path.join(W, m + ".raw"), "rb").read()
    org = MODULOS[m][4]
    tr = json.load(open(os.path.join(W, m + ".trace.json")))
    return ["D 0x%04x 0x%04x texto_%04x %s" % (a, b, a, repr(bytes(raw[a - org:b - 1 - org]).decode("latin1"))) for a, b in tr["params"]]


def main():
    for m, fs in MANO.items():
        L = [x for f in fs for x in lee(f)]
        if m == "pantalla":                                    # la biblioteca de la portada acaba en 0xD9B6 con su propio byte
            L.append("D 0xd9b6 0xd9b7 resto_d9b6 El ultimo byte del fichero")
        if m.startswith("programa"):
            L += tabla(m, L) + textos(m)
        elif m[:5] in ("motor", "panta"):
            L += nombres(m, L)
        with open(os.path.join(S, m + ".notes"), "w", encoding="utf-8", newline="\n") as f:
            f.write("# Generado por tools/anota.py a partir de src/*.mano. No se edita.\n" + "\n".join(L) + "\n")


if __name__ == "__main__":
    main()
