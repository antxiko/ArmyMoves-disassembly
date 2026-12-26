#!/usr/bin/env python3
"""Las imagenes fijas y las animaciones sueltas, dibujadas desde la cinta (tools/pintor.py, tools/formatos.py). Los mapas, en tools/mapas.py.

Uso: imagenes.py carpeta
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import numpy as np  # noqa: E402
import formatos as F  # noqa: E402
import mapas  # noqa: E402
import pintor as P  # noqa: E402
from pantalla import a_imagen  # noqa: E402

VUELTA_A, VUELTA_B = 0.186, 0.125                              # segundos por vuelta, la media de las dos partidas enteras


def portada():
    """0xCF1F-0xCFAE: 6.144 bytes de dibujo y un color por caracter, repetido en sus ocho lineas."""
    d = F._raw("pantalla")
    s = P.Pantalla()
    s.pat[:] = d[:6144]
    s.col[:] = b"".join(bytes([c]) * 8 for c in d[0xCBB0 - 0xB3B0:0xCEB0 - 0xB3B0])
    return s


def suelto(cara, n, color, fondo=None, margen=4):
    """Un dibujo con mascara sobre negro (o el color de fondo), con el color que lleva en el juego."""
    p = F.parte(cara)
    a = n if n > 999 else p.dibujo(n)
    al, an = p.m[a], p.m[a + 1]
    fi = al // 8 + 2
    v = P.Ventana(color if fondo is None else fondo, fi, an // 2 + 2)
    v.dibujo(p, a, 8, 2, color)
    return P.a_pixeles(v)


# cada animacion: cara, color, [(dibujo, vueltas)]
R = lambda *n, v=1: [(k, v) for k in n]                        # noqa: E731
ANIMACIONES = {
    "jeep": ("a", 0x21, R(12, 14)), "camion": ("a", 0x21, R(16, 18)),
    "helicoptero_avanza": ("a", 0x71, R(6, 8, 10)), "helicoptero_quieto": ("a", 0x71, R(0, 2, 4)),
    "avion_tonel": ("a", 0x71, R(20, v=4) + R(22, 24, 26, 28, 30, 32) + R(34, v=4)),
    "silo": ("a", 0xA1, R(58, v=5) + R(60, 62, 60)),
    "explosion": ("a", 0x81, R(48, 50, 52, 50, 48)),
    "soldado_final": ("a", 0x21, R(98, 100)),
    "soldado_anda": ("b", 0x71, R(66, 68, 70)), "soldado_anda_izquierda": ("b", 0x71, R(60, 62, 64)),
    "soldado_escala": ("b", 0xE1, R(72, 74, v=2)), "soldado_granada": ("b", 0x71, R(86, 88)),
    "soldado_granada_izquierda": ("b", 0x71, R(80, 82)),
    "soldado_muere": ("b", 0x71, R(66, v=3) + R(84, 102, 104, 102, 84)),
    "enemigo_muere": ("b", 0x71, R(96, v=3) + R(84, 102, 104, 102, 84)),
    "enemigo_anda": ("b", 0x71, R(96, 98, 100)), "enemigo_anda_izquierda": ("b", 0x71, R(90, 92, 94)),
    "pajaro": ("b", 0xA1, R(34, 36, 38, 40, 42, 40, 38, 36, 34)),
    "ojos": ("b", 0x70, R(54, 54, 54, 56, 58, 56, 54)),
    "vigia": ("b", 0x81, R(6, 8, 10, 8, v=3)), "bandera": ("b", 0x81, R(16, 18, 20, 18, v=3)),
    "telefono": ("b", 0x81, R(28, 30, 32, 30, v=3)), "fuego": ("b", 0x81, R(24, 26, v=3)),
    "puerta": ("b", 0x81, R(0, 2, 4, 4, 2, 0, v=3)),
    "columna_agua": ("b", 0x70, R(52, v=7) + R(50) + R(48, v=2)),
    "estallido": ("b", 0x81, R(22, 58, 22, 58)),
}
SUELTOS = {
    "a": {"misil_sube": (42, 0x21), "misil_recto": (46, 0x21), "disparo_baja": (36, 0x71), "disparo_izquierda": (44, 0x71), "bala": (38, 0x71),
          "submarino": (92, 0x74), "torre_vigia": (102, 0x21), "torre_desierto": (56, 0xB1), "edificio": (82, 0x81), "baliza": (78, 0x81),
          "nube": (66, 0xF1), "nube_grande": (64, 0x71), "isla": (86, 0x74), "isla_palmera": (88, 0x74), "monte": (70, 0x21), "matorral": (68, 0xA1),
          "planta": (96, 0xA1), "pista": (54, 0xA1), "plataforma": (90, 0x71), "bala_sin_uso": (40, 0x71)},
    "b": {"soldado_agachado": (46, 0x71), "soldado_agachado_izquierda": (44, 0x71), "soldado_salta": (76, 0x71), "soldado_salta_izquierda": (78, 0x71),
          "granada": (12, 0x71), "bala_b": (106, 0x71), "bala_enemiga": (108, 0x71), "granada_sin_uso": (14, 0x71), "bala_b_sin_uso": (110, 0x71)},
}


def anima(ruta, cara, color, pasos, escala=3):
    seg = VUELTA_A if cara == "a" else VUELTA_B
    dib = {n: suelto(cara, n, color) for n, _v in pasos}
    al, an = max(d.shape[0] for d in dib.values()), max(d.shape[1] for d in dib.values())
    ims, dur, t = [], [], 0.0
    for n, v in pasos:
        c = np.ones((al, an), np.uint8)
        d = dib[n]
        # los de pie comparten el suelo; los demas, la esquina de arriba
        c[al - d.shape[0]:, (an - d.shape[1]) // 2:(an - d.shape[1]) // 2 + d.shape[1]] = d
        ims.append(a_imagen(c, escala))
        a = round(t * 100)
        t += v * seg
        dur.append((round(t * 100) - a) * 10)
    ims[0].save(ruta, save_all=True, append_images=ims[1:], duration=dur, loop=0, disposal=1, optimize=False)
    print("%-34s %3d imagenes %5.2f s" % (os.path.basename(ruta), len(ims), t))


def piezas(c):
    """Las 45 piezas de las salas, cada una con sus colores, y el numero con el que se piden."""
    from PIL import ImageDraw
    p = F.parte("b")
    L = mapas.lienzo(9 * 108 + 4, 5 * 116 + 4)
    d, fu = ImageDraw.Draw(L), mapas.fuente()
    for k, n in enumerate(range(2, 47)):
        al, an, dat = p.pieza_sala(n)
        cal, can, cd = p.colores_pieza(n)
        v = P.Ventana(0xF1, al // 8, an)
        v.pieza(al, an, dat, 0, 0)
        v.colores(min(cal, v.filas), can, cd, 0, 0)
        im = a_imagen(P.a_pixeles(v)).convert("RGB")
        e = max(1, min(98 // im.width, 98 // im.height, 4))
        x, y = 6 + k % 9 * 108, 18 + k // 9 * 116
        L.paste(im.resize((im.width * e, im.height * e), 0), (x, y))
        d.text((x, y - 15), "%d" % n, (255, 220, 90), font=fu)
    mapas.guarda(L, c, "piezas_salas")


def main(c):
    os.makedirs(c, exist_ok=True)
    g = os.path.join(c, "dibujos")
    os.makedirs(g, exist_ok=True)

    def fija(nombre, s, escala=2):
        a_imagen(s.indices() if hasattr(s, "indices") else s, escala).save(os.path.join(c, nombre + ".png"))
        print(nombre)
    fija("portada", portada())
    fija("menu_1", P.menu("a"))
    fija("menu_2", P.menu("b"))
    fija("menu_2_con_clave", P.menu("b", clave=False))
    for f in range(4):
        v = P.fondo(f)
        fija("fondo_fase%d" % (f + 1), P.a_pixeles(v))
    fija("marcador_1", P.partida("a", P.Ventana(), 5, 0, 7590).indices()[120:184])
    fija("marcador_2", P.partida("a", P.Ventana(), 5, 0, 7590, fase=1).indices()[120:184])
    fija("marcador_5", P.partida("b", P.Ventana(), 9, 0, 5).indices()[120:184])
    fija("rotulo_dinamic", suelto("a", 0x6C78, 0x71))
    piezas(c)
    for cara in "ab":
        for n, (dib, col) in SUELTOS[cara].items():
            a_imagen(suelto(cara, dib, col), 3).save(os.path.join(g, n + ".png"))
    print("%d dibujos sueltos" % sum(len(x) for x in SUELTOS.values()))
    for n, (cara, col, pasos) in ANIMACIONES.items():
        anima(os.path.join(g, n + ".gif"), cara, col, pasos)
    mapas.main(c)


if __name__ == "__main__":
    main(sys.argv[1] if len(sys.argv) > 1 else "work/web/imagenes")
