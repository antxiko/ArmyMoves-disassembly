#!/usr/bin/env python3
"""La musica y los efectos de Army Moves: se ejecuta el motor de sonido (0xBA54-0xBBDE), se apunta lo que escribe en el PSG cuadro a cuadro y
se sintetiza. La cancion es una vuelta entera de su lista (hasta 0xBA8F, donde vuelve a empezar). Los efectos se piden como el programa
(0xA5DE en la primera parte, 0xA7EA en la segunda) y duran hasta que 0xBBFB vuelve a 0.

Uso: sonidos.py carpeta
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from maquina import CUADRO, HZ, Maquina  # noqa: E402
from partida import BUCLE, Juego  # noqa: E402

# desplazamiento en 0xDD36: (fichero, quien lo pide)
EFECTOS = {"a": {0: ("p1_disparo", 0x8EB8), 42: ("p1_avion", 0x9F7B), 100: ("p1_salto_y_vida_extra", 0x9366), 138: ("p1_explosion", 0x9215),
                 168: ("p1_prima", 0x8C2C), 172: ("p1_tecla_definida", 0x87B7)},
           "b": {0: ("p2_salto", 0x8E50), 34: ("p2_disparo", 0x91BC), 40: ("p2_muerte", 0x8ECE), 60: ("p2_lanza_granada", 0x8D23),
                 92: ("p2_final", 0x898B), 134: ("p2_bala_en_el_pajaro", 0x8BFA), 142: ("p2_enemigo_muerto", 0x8C90), 162: ("p2_estallido", 0x8F69)}}
SIN_PEDIR = {"a": (96,), "b": (78, 88)}


def por_cuadros(log, t0, t1):
    n = int((t1 - t0) // CUADRO) + 1
    out = [[] for _ in range(n)]
    for t, r, v in log:
        if t0 <= t <= t1:
            out[int((t - t0) // CUADRO)].append((r, v))
    return out


def cancion(cara):
    """[escrituras por cuadro] de una vuelta de la cancion."""
    g = Maquina().carga(cara)
    g.hasta_pc(0xBA5F)
    g.sonido()
    t0 = g.ciclos
    g.hasta_pc(0xBA8F)
    return por_cuadros(g.sonido(), t0, g.ciclos)


def efecto(cara, n):
    g = Juego(cara, "partida")
    g.llama(0xBA54)                                            # sin musica: cada cambio de trozo de la cancion corta el efecto (0xBABD)
    a = g.v["sonido"]
    g.mem[a], g.mem[a + 1] = n & 255, n >> 8
    g.mem[0xBBFB] = 0
    g.sonido()
    t0 = g.ciclos
    g.llama(0xA5DE if cara == "a" else 0xA7EA)
    for _ in range(400):
        if not g.mem[0xBBFB]:
            break
        g.instrucciones(4000)
    assert not g.mem[0xBBFB]
    return por_cuadros(g.sonido(), t0, g.ciclos)


def main(c):
    from psg_sintesis import MUESTREO, a_mp3, sintetiza
    import numpy as np
    os.makedirs(c, exist_ok=True)
    for cara in "ab":
        todo = [("musica_parte%d" % (1 + (cara == "b")), cancion(cara), True)]
        todo += [(f, efecto(cara, n), False) for n, (f, _q) in EFECTOS[cara].items()]
        for f, cu, larga in todo:
            w = sintetiza(cu, hz=HZ / CUADRO, psg0={7: 0xB8})
            cola = int(0.12 * MUESTREO)
            if not larga:
                w = np.concatenate([w, np.zeros(max(cola, int(0.5 * MUESTREO) - len(w)), np.int16)])
            a_mp3(w, os.path.join(c, f + ".mp3"))
            print("%-26s %5d cuadros %6.2f s" % (f, len(cu), len(w) / MUESTREO))


if __name__ == "__main__":
    main(sys.argv[1] if len(sys.argv) > 1 else "work/web/audio")
