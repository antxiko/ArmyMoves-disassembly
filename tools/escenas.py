#!/usr/bin/env python3
"""Los GIF jugados: el juego ejecutado (tools/maquina.py) con las teclas de tools/guiones.json, una imagen por vuelta y cada una con los ciclos
que ha durado. tools/coteja.py comprueba que esas pantallas son las que salen de dibujar la cinta.

Nada se cambia en la memoria: las escenas salen de las partidas enteras o de jugar desde el principio de una fase.

Uso: escenas.py carpeta [escena ...]
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import numpy as np  # noqa: E402
from pantalla import a_imagen  # noqa: E402
from partida import BUCLE, BUCLE_MENU, ESPERA, HZ, Juego, desde_fase, guion, juega, segunda_parte  # noqa: E402

LEE = 1.6                                                      # segundos que se deja leer un mensaje que espera una tecla


class Camara:
    def __init__(self):
        self.im, self.t, self.info, self.extra = [], [], [], 0.0

    def __call__(self, g):
        espera = g.pc == ESPERA
        self.im.append(g.indices().copy())
        self.t.append(g.ciclos / HZ + self.extra)
        self.info.append(self.datos(g))
        if espera:
            self.extra += LEE

    @staticmethod
    def datos(g):
        m = g.mem
        if g.cara == "a":
            return {"ene": tuple(m[0x7592 + 10 * k + 7] if m[0x7592 + 10 * k] else 0 for k in range(2)), "salto": g.salto, "destello": g.destello,
                    "estado": g.estado, "sitio": g.sitioMapa, "explota": g.explota, "fase": g.fase, "menu": g.menu}
        return {n: getattr(g, n) for n in ("sala", "pajaro", "emboscada", "granadaEne", "lanzando", "en_escala", "saliendo", "salto", "muriendo", "cayendo",
                                           "explosionGrande", "fase", "solX")} | {"muere": max(m[0xCFD0 + 13 * k + 6] if m[0xCFD0 + 13 * k] else 0 for k in range(3)),
                                                                                "vivos": sum(m[0xCFD0 + 13 * k] != 0 for k in range(3)),
                                                                                "granada": min(m[0x7EBB + 4 * k + 3] for k in range(3))}

    def trozo(self, a, b):
        c = Camara()
        c.im, c.t, c.info = self.im[a:b], self.t[a:b], self.info[a:b]
        return c

    def guarda(self, ruta, escala=2, cola=1.0):
        """Las imagenes iguales seguidas se juntan. El GIF cuenta en centesimas: se redondea el tiempo acumulado."""
        t = [x - self.t[0] for x in self.t] + [self.t[-1] - self.t[0] + cola]
        ims, ini = [], []
        for k, p in enumerate(self.im):
            if not ims or (p != ims[-1]).any():
                ims.append(p)
                ini.append(round(t[k] * 100))
        ini.append(round(t[-1] * 100))
        ok, ot = [], []
        for k, p in enumerate(ims):
            if ini[k + 1] - ini[k] >= 2:
                ok.append(a_imagen(p, escala))
                ot.append(ini[k])
        ot.append(ini[-1])
        ok[0].save(ruta, save_all=True, append_images=ok[1:], duration=[10 * (b - a) for a, b in zip(ot, ot[1:])], loop=0, disposal=1, optimize=False)
        print("%-32s %4d imagenes %6.1f s %6d KB" % (os.path.basename(ruta), len(ok), ot[-1] / 100, os.path.getsize(ruta) // 1024), flush=True)


_G = {}


def grabada(n):
    """La fase n entera (1-4), o la segunda parte ("b"): una imagen por vuelta."""
    if n not in _G:
        c = Camara()
        g = segunda_parte() if n == "b" else desde_fase(n)
        juega(g, "parte2" if n == "b" else "fase%d" % n, c)
        _G[n] = c
    return _G[n]


def ventana(c, cuando, antes=6, despues=8, tope=70):
    """El trozo mas largo de c en que se cumple cuando(info), sin pasar de tope, con un poco de lo de antes y de despues."""
    mejor, k = (0, 0), 0
    while k < len(c.info):
        i = k
        while k < len(c.info) and cuando(c.info[k]):
            k += 1
        if min(k - i, tope) > min(mejor[1] - mejor[0], tope):
            mejor = (i, min(k, i + tope))
        k += 1
    i, j = mejor
    assert j > i
    return c.trozo(max(0, i - antes), min(len(c.info), j + despues))


# ------------------------------------------------------------------ los menus y la clave

def menu_1():
    """El rotulo DINAMIC baja y los enemigos de la primera fase pasan por la ventana."""
    from maquina import Maquina
    g = Juego("a")
    Maquina.carga(g, "a")
    c = Camara()
    g.hasta_pc(0x864C)
    for _ in range(17):
        g.hasta_pc(0xAD67)
        c(g)
    for _ in range(170):
        g.hasta_pc(BUCLE_MENU["a"])
        c(g)
    return c


def define_teclas():
    """La tecla 1: el juego pide las ocho teclas una a una."""
    g, c = Juego("a"), Camara()
    g.pulsa("1")
    g.hasta_pc(0x8752)
    g.pulsa()
    for t in ("p", "o", "q", "caps", "a", "espacio", "9", "0"):
        g.hasta_pc(ESPERA)
        c(g)
        g.hasta_pc(0xD7D4)
        g.pulsa(t)
        g.hasta_pc(0xD7DE)
        g.pulsa()
    for _ in range(20):
        g.hasta_pc(BUCLE_MENU["a"])
        c(g)
    return c


def _teclea_clave(g, c, txt):
    g.pulsa("a")
    g.hasta_pc(0x8698)
    g.pulsa()
    for ch in txt:
        g.hasta_pc(ESPERA)
        c(g)
        c.extra += 0.35 - LEE
        g.teclea(ch, ya=True)
    return g.hasta_pc(0x86AE, 0x86E4)


def clave_buena():
    g, c = Juego("b"), Camara()
    for _ in range(12):
        g.hasta_pc(BUCLE_MENU["b"])
        c(g)
    assert _teclea_clave(g, c, "37215") == 0x86AE
    for _ in range(40):
        g.hasta_pc(BUCLE_MENU["b"])
        c(g)
    return c


def clave_mala():
    """Cinco veces mal: el MSX se reinicia."""
    g, c = Juego("b"), Camara()
    for n in range(5):
        assert _teclea_clave(g, c, "12345") == 0x86E4
        g.hasta_pc(ESPERA)
        c(g)
        g.teclea("z", ya=True)
        if n < 4:
            g.hasta_pc(BUCLE_MENU["b"])
            c(g)
    g.hasta_pc(ESPERA)
    c(g)
    g.teclea("z", ya=True)
    g.hasta_pc(0x0000)
    return c


# ------------------------------------------------------------------ la primera parte

def _tipo(n, tipo, **k):
    return ventana(grabada(n), lambda i: tipo in i["ene"], **k)


def fase1_camion():
    return _tipo(1, 2)


def fase1_helicoptero():
    return _tipo(1, 1)


def fase1_llegada():
    c = grabada(1)
    i = next(k for k, x in enumerate(c.info) if x["estado"])
    return c.trozo(i - 25, len(c.im))


def fase1_se_hunde():
    """Sin tocar una tecla: el jeep se cuela por el primer hueco."""
    g, c = desde_fase(1), Camara()
    v = g.vidas
    while g.vidas == v:
        g.vuelta()
        c(g)
    for _ in range(10):
        g.vuelta()
        c(g)
    return c


def sin_vidas_1():
    """La ultima vida, y el final de la partida."""
    g, c = desde_fase(1), Camara()
    while g.vidas > 49:
        g.vuelta()
    while True:
        r = g.vuelta()
        c(g)
        while r == "espera":
            r = g.pasa_espera()
            if r != "menu":
                c(g)
        if r == "menu":
            return c


def fase2_aviones():
    c = grabada(2)
    return ventana(c, lambda i: 3 in i["ene"] or 5 in i["ene"])


def fase2_avion_de_frente():
    return _tipo(2, 4)


def fase2_silo():
    return _tipo(2, 6)


def fase3_submarino():
    return _tipo(3, 6)


def fase4_torre():
    return _tipo(4, 6)


def fase2_vida_extra():
    return ventana(grabada(2), lambda i: i["destello"], antes=8, despues=6)


def _aterriza(n):
    c = grabada(n)
    i = next(k for k, x in enumerate(c.info) if x["estado"])
    return c.trozo(max(0, i - 20), len(c.im))


def fase2_aterriza():
    return _aterriza(2)


def fase4_clave():
    """El final de la primera parte, con el codigo de acceso."""
    return _aterriza(4)


def sin_gasolina():
    """La fase 2 sin aterrizar: el helicoptero sigue recto, se queda sin gasolina y cae."""
    g, c = desde_fase(2), Camara()
    n = 0
    for t in guion("fase2"):
        if g.sitioMapa >= 63:
            break
        g.vuelta(*t)
    v = g.vidas
    while True:
        r = g.vuelta(*(("arriba",) if g.vehY > 24 else ()))
        n += 1
        if g.sitioMapa >= 67:
            c(g)
        while r == "espera":
            r = g.pasa_espera()
            c(g)
        if g.vidas != v:
            break
    for _ in range(12):
        g.vuelta()
        c(g)
    return c


# ------------------------------------------------------------------ la segunda parte

def _b(cuando, **k):
    return ventana(grabada("b"), cuando, **k)


def pajaro_fase5():
    return _b(lambda i: i["pajaro"], tope=60)


def ojos_y_granada():
    c = grabada("b")
    i = next(k for k, x in enumerate(c.info) if x["emboscada"] and x["sala"] < 7)
    return c.trozo(max(0, i - 5), i + 45)


def se_ahoga():
    """Andar hacia la derecha sin saltar."""
    g, c = segunda_parte(), Camara()
    v = g.vidas
    while g.vidas == v:
        g.vuelta("derecha")
        c(g)
    for _ in range(12):
        g.vuelta()
        c(g)
    return c


def lanza_granada():
    """En la valla del cuartel (salas 8-18): el primer sitio del guion desde el que una granada alcanza a un soldado y se sale vivo."""
    g = segunda_parte()
    ultimo = 0
    for k, t in enumerate(guion("parte2")):
        r = g.vuelta(*t)
        while r == "espera":
            r = g.pasa_espera()
        if not 8 < g.sala < 19 or g.salto or g.lanzando or k - ultimo < 12 or not 4 < g.solX < 50:
            continue
        ultimo, f, p = k, g.guarda(), g.puntos()
        c = Camara()
        for n in range(34):
            g.vuelta(*(("fuego1",) if n == 3 else ()))
            c(g)
            if g.muriendo:
                break
        else:
            if g.puntos() > p:
                return c
        g.vuelve(f)
    raise RuntimeError("ninguna alcanza a nadie")


def puerta_fase7():
    c = grabada("b")
    i = next(k for k, x in enumerate(c.info) if x["saliendo"])
    return c.trozo(i - 30, i + 14)


def escala():
    c = grabada("b")
    i = next(k for k, x in enumerate(c.info) if x["en_escala"])
    return c.trozo(i - 10, i + 60)


def soldado_abatido():
    return _b(lambda i: i["muere"] > 0, antes=12, despues=6)


def sin_vidas_2():
    g, c = segunda_parte(), Camara()
    while g.vidas > 49:
        g.vuelta("derecha")
    while True:
        r = g.vuelta("derecha")
        c(g)
        while r == "espera":
            r = g.pasa_espera()
            if r != "menu":
                c(g)
        if r == "menu":
            return c


def fase_completada_5():
    c = grabada("b")
    i = next(k for k, x in enumerate(c.info) if x["sala"] == 8)
    return c.trozo(i - 20, i + 15)


def final():
    c = grabada("b")
    return c.trozo(len(c.im) - 60, len(c.im))


def _entera(n):
    return lambda: grabada(n)


def _salas(a, b):
    def f():
        c = grabada("b")
        i = next(k for k, x in enumerate(c.info) if a <= x["sala"] <= b)
        j = next((k for k, x in enumerate(c.info) if k > i and not a <= x["sala"] <= b), len(c.im))
        return c.trozo(i + (a > 0), j + 1)                     # el letrero de fase completada es de la que se acaba
    return f


ENTERAS = {"entera_fase1": _entera(1), "entera_fase2": _entera(2), "entera_fase3": _entera(3), "entera_fase4": _entera(4),
           "entera_fase5": _salas(0, 7), "entera_fase6": _salas(8, 19), "entera_fase7": _salas(20, 35)}
ESCENAS = [menu_1, define_teclas, clave_buena, clave_mala, fase1_camion, fase1_helicoptero, fase1_llegada, fase1_se_hunde, sin_vidas_1, fase2_aviones,
           fase2_avion_de_frente, fase2_silo, fase2_vida_extra, fase2_aterriza, sin_gasolina, fase3_submarino, fase4_torre, fase4_clave, pajaro_fase5,
           ojos_y_granada, se_ahoga, fase_completada_5, lanza_granada, soldado_abatido, puerta_fase7, escala, sin_vidas_2, final]


def main(d, cuales):
    os.makedirs(d, exist_ok=True)
    for f in ESCENAS:
        if not cuales or f.__name__ in cuales:
            f().guarda(os.path.join(d, f.__name__ + ".gif"))
    for n, f in ENTERAS.items():
        if not cuales or n in cuales or "enteras" in cuales:
            f().guarda(os.path.join(d, n + ".gif"), escala=1, cola=2.0)


if __name__ == "__main__":
    main(sys.argv[1] if len(sys.argv) > 1 else "work/web/gif", sys.argv[2:])
