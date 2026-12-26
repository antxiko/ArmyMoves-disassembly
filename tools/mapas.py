#!/usr/bin/env python3
"""Los mapas enteros, montados desde la cinta con tools/pintor.py. Cada uno a tamano real y reducido a la mitad (_peq).

Primera parte. Cada fase es una lista de 73 objetos que entran de uno en uno cada diez vueltas (0xA546) y cruzan la ventana cada uno a su
velocidad. El mapa pone cada objeto donde esta cuando pasa por el centro de la ventana, con el fondo repetido cada 30 columnas, que es lo que
hacen las franjas de 0xB06E. En la fase del jeep se avanza hacia la derecha a medio caracter por vuelta; en las del helicoptero, hacia la
izquierda, y la escala es la de la franja central, un caracter por vuelta.

Segunda parte. Las salas, unas junto a otras como las une 0xA1D6: la selva (0-7), el cuartel por fuera (8-19) y por dentro (20-35, cuatro por piso).

Uso: mapas.py carpeta
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import formatos as F  # noqa: E402
import pintor as P  # noqa: E402
from pantalla import a_imagen  # noqa: E402

COLOR_OBJETO = {78: 0x81, 56: 0xB1, 82: 0x81, 64: 0x71, 66: 0xF1, 102: 0x21}                 # 0x89F9 y 0xA246


def signo(b):
    return b - 256 if b > 127 else b


def sitios(f):
    """[(indice, vuelta en que entra, X, Y, dibujo, velocidad, X del mapa en medios caracteres)] de los objetos de una fase."""
    p, out = F.parte("a"), []
    paso = 1 if f == 0 else 2
    for k, (_s, x, y, d, v) in enumerate(p.mapa(f)):
        if (x, y, d, v) == (0, 0, 0, 0) or d == 0:
            continue
        t = max(0, (k - 3) * 10)
        x, v = signo(x) if f else x, signo(v)
        centro = t + (30 - x) / v
        out.append((k, t, x, y, d, v, 30 + centro * paso * (1 if f == 0 else -1)))
    return out


def fase(f):
    """Una Ventana tan larga como la fase, y donde empieza (en medios caracteres)."""
    p, s = F.parte("a"), sitios(f)
    fo = P.fondo(f)
    izq = int(min(min(x[6] for x in s), 0)) - 30
    der = int(max(max(x[6] for x in s), 60)) + 50
    izq -= izq % 60                                            # el fondo se repite cada 60 medios caracteres
    der += -(der - izq) % 60
    v = P.Ventana(0, 13, (der - izq) // 2)
    for c in range(v.AN):
        for y in range(104):
            v.pat[y * v.AN + c] = fo.pat[y * 30 + c % 30]
        for y in range(13):
            v.col[y * v.AN + c] = fo.col[y * 30 + c % 30]
    for _k, _t, _x, y, d, _v, mx in s:
        dibuja_lejos(v, p, d, y, round(mx) - izq, COLOR_OBJETO.get(d))
    return v, izq, s


def dibuja_lejos(v, p, d, y, x, color):
    """Un dibujo con mascara en una Ventana mas ancha de lo que cabe en siete bits de X."""
    c0 = max(0, x // 2 - 20)
    tro = P.Ventana(0, 13, 60)
    n = min(60, v.AN - c0)
    for k in range(104):
        tro.pat[k * 60:k * 60 + n] = v.pat[k * v.AN + c0:k * v.AN + c0 + n]
    for k in range(13):
        tro.col[k * 60:k * 60 + n] = v.col[k * v.AN + c0:k * v.AN + c0 + n]
    tro.dibujo(p, p.dibujo(d), y, x - 2 * c0, color)
    for k in range(104):
        v.pat[k * v.AN + c0:k * v.AN + c0 + n] = tro.pat[k * 60:k * 60 + n]
    for k in range(13):
        v.col[k * v.AN + c0:k * v.AN + c0 + n] = tro.col[k * 60:k * 60 + n]


def tira_salas(ns, adornos=True):
    """Las salas en fila, con lo que tienen fijo: el puesto de cada una (0x949C)."""
    import numpy as np
    out = []
    for n in ns:
        v = sala_vestida(n) if adornos else P.sala(n)[0]
        out.append(P.a_pixeles(v))
    return np.concatenate(out, axis=1)


def primer_dibujo(clase):
    """El primer dibujo de un puesto: 0x7E76 + clase, saltando los 0xFF."""
    m = F.parte("b").m
    a = 0x7E76 + clase
    return m[a] if m[a] != 0xFF else m[0x7E76 + m[a + 1]]


def sala_vestida(n):
    p = F.parte("b")
    v, _c = P.sala(n)
    x, y, clase = p.puesto(n)
    if clase > 1:
        v.dibujo(p, p.dibujo(primer_dibujo(clase)), y, x, 0x81, 0)
    return v


# ------------------------------------------------------------------ a imagen, con rotulos

def fuente(t=11):
    from PIL import ImageFont
    return ImageFont.truetype("C:/Windows/Fonts/consola.ttf" if os.name == "nt" else "DejaVuSansMono.ttf", t)


def lienzo(an, al):
    from PIL import Image
    return Image.new("RGB", (an, al), (24, 24, 28))


def guarda(im, carpeta, nombre, reduce=2):
    from PIL import Image
    im.save(os.path.join(carpeta, nombre + ".png"), optimize=True)
    im.resize((max(1, im.width // reduce), max(1, im.height // reduce)), Image.BOX).save(os.path.join(carpeta, nombre + "_peq.png"), optimize=True)
    print("%-26s %5d x %4d" % (nombre, im.width, im.height))


TX = {"es": {"sale": "salida", "llega": "llegada", "sala": "sala %d", "puerta": "puerta a la %d", "meta": "caja fuerte: el final", "entra": "de la 19",
             "sube": "sube a la %d", "baja": "baja a la %d", "sale8": "de la selva", "a28": "arriba, a la 28"},
      "en": {"sale": "start", "llega": "end", "sala": "room %d", "puerta": "door to %d", "meta": "safe: the end", "entra": "from 19",
             "sube": "up to %d", "baja": "down to %d", "sale8": "from the jungle", "a28": "up, to 28"}}


def mapa_fase(f, idioma, filas):
    """La tira de una fase partida en renglones, con la vuelta de cada tramo."""
    from PIL import ImageDraw
    v, izq, _s = fase(f)
    im = a_imagen(P.a_pixeles(v)).convert("RGB")
    an = -(-im.width // filas // 240) * 240
    t = TX[idioma]
    L = lienzo(an + 8, filas * (104 + 20) + 4)
    d, fu = ImageDraw.Draw(L), fuente()
    for k in range(filas):
        # las fases del helicoptero van hacia la izquierda: el primer renglon es el trozo de la derecha
        x0 = k * an if f == 0 else im.width - (k + 1) * an
        L.paste(im.crop((x0, 0, x0 + an, 104)), (4, 18 + k * 124))
        fl = "%d/%d %s" % (k + 1, filas, ">>>" if f == 0 else "<<<")
        d.text((6 if f == 0 else an - 60, 3 + k * 124), fl, (255, 220, 90), font=fu)
    for x_medio, txt in ((_vehiculo_x(f), t["sale"]), (_llegada_x(f), t["llega"])):
        px = (x_medio - izq) * 4
        k = int(px // an) if f == 0 else int((im.width - 1 - px) // an)
        x0 = k * an if f == 0 else im.width - (k + 1) * an
        d.text((min(max(4 + px - x0, 70), an - 120), 3 + k * 124), txt, (140, 230, 255), font=fu)
    return L


def _vehiculo_x(f):
    return F.parte("a").fase(f)[3]


def _llegada_x(f):
    fin = [s for s in sitios(f) if s[4] in ((82,) if f == 0 else (54, 90))]
    return fin[-1][6]


def mapa_tira(ns, idioma, columnas, extra):
    from PIL import ImageDraw
    filas = -(-len(ns) // columnas)
    t = TX[idioma]
    L = lienzo(columnas * 244 + 4, filas * 124 + 4)
    d, fu = ImageDraw.Draw(L), fuente()
    for k, n in enumerate(ns):
        x, y = 4 + k % columnas * 244, 18 + k // columnas * 124
        L.paste(a_imagen(P.a_pixeles(sala_vestida(n))).convert("RGB"), (x, y))
        d.text((x + 2, y - 15), t["sala"] % n, (255, 220, 90), font=fu)
        if n in extra:
            d.text((x + 66, y - 15), extra[n], (140, 230, 255), font=fu)
    return L


def interior(idioma):
    t, p = TX[idioma], F.parte("b")
    ex = {}
    for k in range(8):
        s, a, _x = p.m[0x7E9B + 3 * k:0x7E9B + 3 * k + 3]
        ex[s] = t["puerta"] % a
    for n, (q, a) in {24: ("baja", 28), 29: ("baja", 33), 31: ("baja", 35), 32: ("sube", 28), 33: ("sube", 29), 35: ("sube", 31)}.items():
        ex[n] = (ex[n] + ", " if n in ex else "") + t[q] % a
    ex[23] = t["meta"]
    ex[28] = t["entra"] + "; " + ex[28]
    return mapa_tira(list(range(20, 36)), idioma, 4, ex)


def main(c):
    os.makedirs(c, exist_ok=True)
    for idioma, suf in (("es", ""), ("en", "_en")):
        t = TX[idioma]
        for f in range(4):
            guarda(mapa_fase(f, idioma, 3 if f == 0 else 5), c, "mapa_fase%d%s" % (f + 1, suf))
        guarda(mapa_tira(list(range(8)), idioma, 4, {0: t["sale"]}), c, "mapa_fase5_selva" + suf)
        guarda(mapa_tira(list(range(8, 20)), idioma, 4, {8: t["sale8"], 19: t["a28"]}), c, "mapa_fase6_cuartel" + suf)
        guarda(interior(idioma), c, "mapa_fase7_interior" + suf)


if __name__ == "__main__":
    main(sys.argv[1] if len(sys.argv) > 1 else "work/web/imagenes")
