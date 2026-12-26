#!/usr/bin/env python3
"""Lo que dibuja tools/pintor.py contra lo que hay en la VRAM cuando lo pinta el juego.

Calco sigue una partida: cada vez que el programa llama al motor (0xA988, 0xA98B, 0xB06E, 0xB071, 0xA991) o monta una fase o una sala, hace lo
mismo con el pintor, que lee los dibujos de la cinta, y en cada volcado (0xAD67) compara los 6.240 bytes de la ventana con la VRAM.
"""
import copy
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import formatos as F  # noqa: E402
import pintor as P  # noqa: E402
from partida import BUCLE, ESPERA, JUEGO, MENU, Juego  # noqa: E402

COMUNES = (0xA988, 0xA98B, 0xA991, 0xB083, 0xB10D, 0xAD67, 0xAD19)
SITIOS = {"a": COMUNES + (0xA67D, 0xA2D8, 0xA2DB), "b": COMUNES + (0xA877, 0xA442, 0xA755)}


def distinto(s, g, zona=range(6144)):
    """Bytes de patrones y de colores en que una Pantalla y la VRAM no coinciden, y puntos distintos a la vista."""
    b = sum(s.pat[a] != g.vram[a] for a in zona) + sum(s.col[a] != g.vram[0x2000 + a] for a in zona)
    return b, int((s.indices(g.vr[7] & 15 or 1) != g.indices()).sum())


class Calco:
    def __init__(self, g, base=None):
        self.g, self.p = g, F.parte(g.cara)
        self.v = copy.deepcopy(base) if base else P.Ventana()
        self.tapado = []
        self.cuadros, self.mal, self.dibujos = 0, [], 0
        self.vistos = set()

    def hasta(self, *fin):
        """Como hasta_pc, calcando por el camino."""
        g, m = self.g, self.g.mem
        sit = SITIOS[g.cara]
        while True:
            pc = g.hasta_pc(*sit, *fin)
            if pc in fin:
                return pc
            if pc in (0xA988, 0xA98B):
                col = m[0xD1BC] if m[0xAB5A] == 0xFD else None
                rec = (m[0xA994], m[0xA995]) if pc == 0xA98B else None
                a = g.w(0xD09A)
                self.vistos.add(a)
                self.dibujos += 1
                # con recorte, el puntero va ya detras de la cabecera
                self.tapado.append(self.v.dibujo(self.p, a - 2 if rec else a, m[0xD098], m[0xD099], col, m[0xAB6E] != 0, rec))
            elif pc == 0xA991:                                 # repone del ultimo al primero: los patrones y luego los colores
                for tp, tc in reversed(self.tapado):
                    for q, b in tp:
                        self.v.pat[q] = b
                    for q, b in tc:
                        self.v.col[q] = b
                self.tapado = []
            elif pc in (0xB083, 0xB10D):
                self.v.corre(m[0xB076], m[0xB077], m[0xB078], m[0xB079], m[0xB07A], pc == 0xB10D)
            elif pc == 0xAD19:                                 # la ventana se lee de la pantalla: aqui se toma la del pintor
                if self.g.cara == "a" and m[0xCEB6]:
                    s = P.menu("a", rotulo=self.cuadros > 5)
                    self.v = P.saca_ventana(s)
                elif self.g.cara == "b":
                    self.v = P.saca_ventana(P.menu("b", clave=m[0xDE40] == 0))
            elif pc in (0xA67D, 0xA877):
                c = P.color_fase(m[0xCEB2]) if g.cara == "a" else P.color_sala(m[0xCEB0])
                self.v = P.Ventana(c)
            elif pc == 0xA2DB:
                self.v = P.fondo(m[0xCEB2])
            elif pc == 0xA442 and not m[0xCF72]:
                self.v, self.choques = P.sala(m[0xCEB0])
            elif pc == 0xA755:                                 # 0xA755: la pieza 21 encima del soldado, con sus colores
                self.v.pieza(*self.p.pieza_sala(21), 21, 72)
                self.v.colores(*self.p.colores_pieza(21), 21, 9)
                self.mancha()
            elif pc == 0xAD67:
                self.compara()

    def mancha(self):
        """Un fallo del juego. En la sala 19 el programa deja puesto el salto a 0xD30E, que pinta una fila de colores de mas; esa fila cae ya
        fuera del bufer, en 0xCA1C + 21, 22 y 23, donde se guardan los colores tapados. Al reponerlos salen del color 0xB1."""
        sitio = 0
        for tp, tc in self.tapado:
            if not tc:
                continue
            for k in range(21, 24):
                if 0 <= k - sitio - 4 < len(tc):
                    tc[k - sitio - 4] = (tc[k - sitio - 4][0], 0xB1)
            sitio += 4 + len(tc)

    def compara(self):
        import numpy as np
        vr = np.frombuffer(bytes(self.g.vram), np.uint8)
        pat = vr[512:512 + 13 * 256].reshape(13, 32, 8)[:, 1:31]
        col = vr[0x2200:0x2200 + 13 * 256].reshape(13, 32, 8)[:, 1:31]
        mp = np.frombuffer(bytes(self.v.pat), np.uint8).reshape(13, 8, 30).transpose(0, 2, 1)
        mc = np.frombuffer(bytes(self.v.col), np.uint8).reshape(13, 30, 1)
        n = int((pat != mp).sum() + (col != mc).sum())
        self.cuadros += 1
        if n:
            self.mal.append((self.cuadros, n))

    def vuelta(self, *teclas):
        g = self.g
        g.pulsa(*[JUEGO.get(t, t) for t in teclas])
        return self.hasta(BUCLE[g.cara], ESPERA, MENU[g.cara])

    def juega(self, nombre):
        """Un guion de tools/guiones.json, calcado."""
        from partida import guion
        for t in guion(nombre):
            pc = self.vuelta(*t)
            while pc == ESPERA:
                self.g.pulsa()
                self.g.hasta_pc(0xD7D4)
                self.g.pulsa("z")
                self.g.hasta_pc(0xD7DE)
                self.g.pulsa()
                pc = self.hasta(BUCLE[self.g.cara], ESPERA, MENU[self.g.cara])
            if pc == MENU[self.g.cara]:
                return "menu"
        return "bucle"


def menus():
    """{nombre: (bytes distintos, puntos distintos)} de las pantallas fijas."""
    r = {}
    import imagenes
    g = Juego("a")
    g.carga("a", hasta=0x9024)
    s = imagenes.portada()
    r["portada"] = distinto(s, g)
    for c in "ab":
        g = Juego(c)
        r["menu_" + c] = distinto(P.menu(c), g)
        g.a_jugar()
        fuera = [a for a in range(6144) if not (512 <= a < 512 + 13 * 256 and 8 <= a % 256 < 248)]
        g.vuelta()
        s = P.partida(c, P.Ventana(), g.vidas - 48, g.puntos(), 7590 if c == "a" else g.fase)
        r["marcador_" + c] = distinto(s, g, fuera)[0]
    return r


def entera(cara):
    """La parte entera, jugada con su guion y calcada. (volcados, volcados con algun byte distinto, dibujos, fin, dibujos distintos usados)."""
    g = Juego(cara)
    if cara == "b":
        g.da_clave("37215")
    k = Calco(g, P.saca_ventana(P.menu(cara, clave=False)))
    g.pulsa("3")
    k.hasta(BUCLE[cara])
    g.pulsa()
    k.cuadros, k.mal = 0, []                                   # el ultimo volcado del menu ya habia empezado
    fin = "bucle"
    for n in ([n for n in ("fase1", "fase2", "fase3", "fase4")] if cara == "a" else ("parte2",)):
        fin = k.juega(n)
    return k.cuadros, k.mal, k.dibujos, fin, k.vistos


def main():
    for n, d in menus().items():
        print("%-12s %s" % (n, d))
    for c in "ab":
        q, mal, d, fin, vis = entera(c)
        print("parte %s: %d volcados calcados con %d dibujos, %d con algun byte distinto %s; acaba en %s; %d dibujos distintos" % (c, q, d, len(mal), mal[:6], fin, len(vis)))


if __name__ == "__main__":
    main()
