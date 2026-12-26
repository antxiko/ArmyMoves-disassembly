#!/usr/bin/env python3
"""Las pantallas de Army Moves dibujadas desde la cinta, con las mismas cuentas que el juego (cada funcion dice de donde salen).

Ventana es el bufer de 30 columnas x 104 lineas (0xBC66 y 0xC896) y Pantalla, los 6.144 bytes de patrones y los 6.144 de colores de la VRAM.
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import formatos as F  # noqa: E402

ESPEJO = bytes(int("{:08b}".format(i)[::-1], 2) for i in range(256))


class Ventana:
    AN = 30

    def __init__(self, color=0, filas=13, columnas=30):
        self.AN, self.filas = columnas, filas
        self.pat = bytearray(filas * 8 * columnas)
        self.col = bytearray([color]) * (filas * columnas)

    def pieza(self, al, an, d, x, y):
        """0xD2C8 con el ret de 0xD2FE: copia los bytes; el color no lo toca."""
        for k in range(al):
            for c in range(an):
                a = (y + k) * self.AN + x + c
                if a < len(self.pat):
                    self.pat[a] = d[k * an + c]

    def colores(self, al, an, d, x, fila):
        """0xBC24"""
        for k in range(al):
            for c in range(an):
                a = (fila + k) * self.AN + x + c
                if a < len(self.col):
                    self.col[a] = d[k * an + c]

    def dibujo(self, p, a, y, x, color=None, de_mas=1, recorte=None):
        """0xA988: un dibujo con mascara en (Y, X); X en medios caracteres. Con color, 0xAB5A lo pone en los caracteres que toca.

        de_mas es el `inc a` de 0xAB6E: una fila de colores de mas (la segunda parte lo cambia por un nop).
        Devuelve lo tapado, como las listas de 0xAC27 y 0xAC54: [(sitio, byte de antes)] de los patrones y de los colores."""
        tp, tc = [], []
        lin = p.lineas(a)
        an = p.m[a + 1]
        if recorte:
            an = recorte[1]
        alto = recorte[0] if recorte else len(lin)
        H = self.filas * 8
        # la Y, 0xAA77: por encima de la linea 104 es negativa si al sumarle el alto da la vuelta
        y0 = y
        if y >= H:
            y0 = y - 256
            if y0 + alto <= 0:
                return tp, tc
        ini = max(0, -y0)
        fin = min(alto, H - y0)
        if fin <= ini:
            return tp, tc
        # la X, 0xAA66: siete bits con signo
        impar, c = x & 1, x >> 1 & 0x7F
        if c & 0x40:
            c -= 128
        cols = (an >> 1) + impar
        ci = max(0, -c)
        cf = min(cols, self.AN - c)
        if cf <= ci:
            return tp, tc
        if color is not None:
            fila0 = (y0 + ini) >> 3
            for f in range((fin - ini >> 3) + de_mas):
                for k in range(ci, cf):
                    q = (fila0 + f) * self.AN + c + k
                    if q < len(self.col):
                        tc.append((q, self.col[q]))
                        self.col[q] = color
        for k in range(ini, fin):
            d, m = lin[k] if k < len(lin) else (bytes(an // 2), b"\xFF" * (an // 2))
            if impar:                                          # 0xABF2
                h = d.hex()
                d = bytes.fromhex("0" + h + "0")
                m = bytes.fromhex("f" + m.hex() + "f")
            for j in range(ci, cf):
                q = (y0 + k) * self.AN + c + j
                tp.append((q, self.pat[q]))
                self.pat[q] = self.pat[q] & m[j] | d[j]
        return tp, tc

    def corre(self, linea, columna, alto, ancho, paso, derecha):
        """0xB083 y 0xB10D: una franja que da la vuelta, en medios caracteres."""
        for y in range(linea, linea + alto):
            a = y * self.AN + columna
            h = self.pat[a:a + ancho].hex()
            h = h[-paso:] + h[:-paso] if derecha else h[paso:] + h[:paso]
            self.pat[a:a + ancho] = bytes.fromhex(h)


class Pantalla:
    def __init__(self, color=0xF1):
        self.pat = bytearray(6144)
        self.col = bytearray([color]) * 6144

    def pieza(self, al, an, d, x, y, color):
        """0xD255: por caracteres, y el color en los ocho bytes de cada uno."""
        for f in range(al // 8):
            for c in range(an):
                a = (y // 8 + f) * 256 + (x + c) * 8
                if a >= 6144:
                    continue
                for k in range(8):
                    self.pat[(a + k) % 6144] = d[(f * 8 + k) * an + c]
                    self.col[(a + k) % 6144] = color

    def texto(self, p, col, fila, t, color, colores=None):
        """0xD903. Solo hay letras del ! a la Z; el espacio y el resto salen de lo que haya en 0xB734 + 8 x codigo."""
        for k, ch in enumerate(t.encode("latin1")):
            a = fila * 256 + (col + k) * 8
            self.pat[a:a + 8] = p.m[0xB734 + 8 * ch:0xB734 + 8 * ch + 8]
            self.col[a:a + 8] = bytes([color]) * 8 if colores is None else colores

    def ventana(self, v):
        """0xAD13: el bufer, a las filas 2-14 desde la columna 1."""
        for f in range(v.filas):
            for c in range(v.AN):
                a = (f + 2) * 256 + (c + 1) * 8
                for k in range(8):
                    self.pat[a + k] = v.pat[(f * 8 + k) * v.AN + c]
                    self.col[a + k] = v.col[f * v.AN + c]

    def indices(self, fondo=1):
        import numpy as np
        pat = np.frombuffer(bytes(self.pat), np.uint8).reshape(24, 32, 8)
        col = np.frombuffer(bytes(self.col), np.uint8).reshape(24, 32, 8)
        bits = np.unpackbits(pat[..., None], axis=3)
        pix = np.where(bits, (col >> 4)[..., None], (col & 15)[..., None])
        pix = np.where(pix == 0, fondo, pix).astype(np.uint8)
        return pix.transpose(0, 2, 1, 3).reshape(192, 256)


def a_pixeles(v, fondo=1):
    """Los puntos de una Ventana, en indices de color."""
    import numpy as np
    pat = np.frombuffer(bytes(v.pat), np.uint8).reshape(v.filas * 8, v.AN)
    col = np.frombuffer(bytes(v.col), np.uint8).reshape(v.filas, v.AN).repeat(8, axis=0)
    bits = np.unpackbits(pat[:, :, None], axis=2)
    pix = np.where(bits, (col >> 4)[:, :, None], (col & 15)[:, :, None])
    return np.where(pix == 0, fondo, pix).astype(np.uint8).reshape(v.filas * 8, v.AN * 8)


# ------------------------------------------------------------------ la segunda parte: salas

def color_sala(n):
    return 0x70 if n <= 7 else 0x81 if n <= 19 else 0xF1       # 0xA82C


def sala(n, tapa=True):
    """0xA398-0xA673: las piezas de la sala y la lista de choques [(clase, Y, X, alto, ancho)]."""
    p, v, choques = F.parte("b"), Ventana(color_sala(n)), []
    for pieza, x, y, rep, veces, clase in p.sala(n):
        al, an, d = p.pieza_sala(pieza)
        cal, can, cd = p.colores_pieza(pieza)
        x0, y0 = x, y
        for _ in range(veces):
            v.pieza(al, an, d, x, y)
            v.colores(cal, can, cd, x, y // 8)
            if rep == 252:
                x += an
            if rep == 254:
                y += al
        if rep is None:
            x, y = x + an, y + al
        if clase:                                              # 0xA4F3
            choques.append((clase, y0, x0 * 2, (y - y0) or al, ((x - x0) or an) * 2))
    return v, choques


# ------------------------------------------------------------------ la primera parte: fondos

def color_fase(f):
    return (0x21, 0x71, 0xA1, 0xF1)[f]                         # 0xA626


def fondo(f, ancho=30):
    """0xA288: las piezas del fondo de una fase y los colores del suelo."""
    p = F.parte("a")
    ords = p.fase(f)[0]
    v = Ventana(color_fase(f))
    for pieza, x, y, rep, veces, _dato in ords:
        x //= 2                                                # 0xA311
        al, an, d = _pieza_a(p, pieza)
        for _ in range(veces):
            v.pieza(al, an, d, x, y)
            if rep == 252:
                x += an
            if rep == 254:
                y += al
    a = 0x6A90 + 122 * f
    v.colores(p.m[a], p.m[a + 1], p.m[a + 2:a + 122], 0, 9)
    return v


def _pieza_a(p, n):
    """0xA3E8 y 0xBA14: la parte de dibujo, sin la mascara; de la 52 en adelante, en el espejo."""
    esp = n > 51
    a = p.dibujo(2 * (n - 52 if esp else n))
    lin = [d for d, _m in p.lineas(a)]
    if esp:
        lin = [bytes(ESPEJO[b] for b in reversed(d)) for d in lin]
    return len(lin), len(lin[0]), b"".join(lin)


# ------------------------------------------------------------------ pantallas enteras

def marco(p, lista, color, cambios=()):
    """0xA4FA / 0xA738: borra la pantalla y pinta una lista de piezas del marco. Devuelve la Pantalla."""
    s = Pantalla(color)
    m = p.m
    antes = {a: m[a] for a, _v in cambios}
    for a, v in cambios:
        m[a] = v
    for n, x, y, rep, veces, _d in p.ordenes(lista):
        al, an, d = p.pieza_marco(n)
        for _ in range(veces):
            s.pieza(al, an, d, x, y, 0x41)
            if rep == 252:
                x += an
            if rep == 254:
                y += al
    for a, v in antes.items():
        m[a] = v
    return s


def saca_ventana(s):
    """0xAD11: de la pantalla al bufer."""
    v = Ventana()
    for f in range(13):
        for c in range(30):
            a = (f + 2) * 256 + (c + 1) * 8
            for k in range(8):
                v.pat[(f * 8 + k) * 30 + c] = s.pat[a + k]
            v.col[f * 30 + c] = s.col[a + 7]
    return v


def menu(cara, rotulo=True, clave=True):
    """El menu, con los textos del propio programa: 0x8580-0x864F en la primera parte y 0x84D0-0x85B0 en la segunda."""
    p = F.parte(cara)
    s = marco(p, 0xB7A2, 0xF1 if cara == "a" else 0x01)
    if cara == "a":
        t = [(4, 10, "1-TECLADO", 0xF1), (4, 12, "2-JOYSTICK", 0xF1), (20, 10, "3-JUGAR", 0xF1), (20, 12, "M-MUSICA", 0xF1)]
    else:
        t = [(11, 5, "1-TECLADO", 0xF1), (11, 7, "2-JOYSTICK", 0xF1), (11, 9, "3-JUGAR", 0xF1), (11, 11, "M-MUSICA", 0xF1)]
        if clave:
            t.append((7, 13, "A-CODIGO DE ACCESO", 0xF1))
    t += [(4, 17, "PROGRAMA POR VICTOR RUIZ", 0xA1), (2, 19, "COPYRIGHT DINAMIC SOFT. 1987", 0xA1)]
    for x, y, txt, c in t:
        s.texto(p, x, y, txt, c)
    if cara == "a" and rotulo:
        v = saca_ventana(s)
        v.dibujo(p, 0x6C78, 8, 6, 0x71)                        # 0x8CFB, en el ultimo paso
        s.ventana(v)
    return s


def vehiculo_marcador(s, p, n):
    """0x88FA y 0xA693: el dibujo sin su mascara, en verde, dentro del recuadro."""
    lin = [d for d, _m in p.lineas(p.dibujo(n))]
    s.pieza(len(lin), len(lin[0]), b"".join(lin), *((5, 136) if p.cara == "a" else (6, 136)), 0x21)


def partida(cara, v, vidas, puntos, ultimo, fase=0):
    """La pantalla de la partida: marco, marcador y la ventana v. ultimo es la gasolina en la primera parte y la fase en la segunda."""
    p = F.parte(cara)
    s = marco(p, 0xB7CF, 0xF1 if cara == "a" else 0x01, [(0xB834, 120)] + ([(0xB832, 1)] if cara == "b" else []))
    for a in list(range(0x1068, 0x1068 + 64)) + list(range(0x10C8, 0x10C8 + 40)):   # 0xA48B / 0xA6C9: los rotulos, en amarillo
        s.col[a] = 0xA1
    s.texto(p, 2, 18, chr(48 + vidas), 0xF1)
    s.texto(p, 14, 19, "%05d0" % (puntos // 10), 0xF1)
    s.texto(p, 25, 19, "%05d" % ultimo, 0xF1)
    vehiculo_marcador(s, p, (12 if fase == 0 else 6) if cara == "a" else 46)
    s.ventana(v)
    return s
