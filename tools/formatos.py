#!/usr/bin/env python3
"""Los datos de Army Moves tal como quedan en la memoria, leidos de los binarios de la cinta (work/*.raw), y sus formatos.

parte("a") y parte("b") dan la memoria de cada parte: los datos en 0x4150, el programa en 0x82DC y el motor en 0xA988. No ejecuta nada.
"""
import os

W = os.path.join(os.path.dirname(os.path.dirname(os.path.abspath(__file__))), "work")


def _raw(n):
    with open(os.path.join(W, n + ".raw"), "rb") as f:
        return f.read()


class Parte:
    def __init__(self, cara):
        self.cara = cara
        self.m = bytearray(65536)
        for n, a in (("datos_", 0x4150), ("programa_", 0x82DC), ("motor_", 0xA988)):
            d = _raw(n + cara)
            if n == "datos_":
                d = d[:0x3EAF]                                 # lo que copia 0x903A
            self.m[a:a + len(d)] = d

    def w(self, a):
        return self.m[a] | self.m[a + 1] << 8

    # ---- dibujos con mascara: (alto, ancho en medios caracteres, direccion de las lineas)
    def dibujo(self, n):
        """n es el numero par que usa el programa (0x95A5 en la primera parte, 0x9F2A en la segunda)."""
        a = self.w(0x6A28 + n) + 0x4150 if self.cara == "a" else self.w(0x6D14 + n) + 0x4DA4
        return a

    def lineas(self, a):
        """[(bytes de dibujo, bytes de mascara)] de un dibujo con mascara."""
        al, an = self.m[a], self.m[a + 1]
        a += 2
        return [(bytes(self.m[a + y * an:a + y * an + an // 2]), bytes(self.m[a + y * an + an // 2:a + (y + 1) * an])) for y in range(al)]

    # ---- piezas sin mascara: (alto, ancho en caracteres, bytes)
    def pieza(self, a):
        al, an = self.m[a], self.m[a + 1]
        return al, an, bytes(self.m[a + 2:a + 2 + al * an])

    def pieza_marco(self, n):
        return self.pieza(self.w(0xB77A + 2 * n) + 0xB25C)     # 0xA3C3, 0xA5DF

    def pieza_sala(self, n):
        return self.pieza(self.w(0x4D44 + 2 * n) + 0x4150)     # 0xA5FA

    def colores_pieza(self, n):
        a = self.w(0x6F53 + 2 * n) + 0x6D84                    # 0xA612
        al, an = self.m[a], self.m[a + 1]
        return al, an, bytes(self.m[a + 2:a + 2 + al * an])

    def ordenes(self, a):
        """Una lista de ordenes de dibujo: [(pieza, columna, linea, repite, veces, dato)]. repite: None, 252 (derecha) o 254 (abajo)."""
        quedan, a, out = self.m[a] - 1, a + 1, []
        while quedan:
            p, x, y, d = self.m[a:a + 4]
            if d > 251:
                out.append((p, x, y, d, self.m[a + 4], self.m[a + 5]))
                a, quedan = a + 6, quedan - 6
            else:
                out.append((p, x, y, None, 1, d))
                a, quedan = a + 4, quedan - 4
        return out

    # ---- la primera parte
    def fase(self, f):
        """(ordenes del fondo, X maxima, X minima, X de salida, Y de salida) de la fase f (0-3): 0x8854-0x888C."""
        a = 0x7632 + 370 * f + 365
        fo, xmax, xmin, x, y = self.m[a:a + 5]
        return self.ordenes(0x7CAE + fo), xmax, xmin, x, y

    def mapa(self, f):
        """Los 73 objetos: (sitio, X, Y, dibujo, velocidad) (0xA596)."""
        a = 0x7632 + 370 * f
        return [tuple(self.m[a + 5 * k:a + 5 * k + 5]) for k in range(73)]

    # ---- la segunda parte
    def sala(self, n):
        return self.ordenes(self.w(0x7DD7 + 2 * n) + 0x6FB3)   # 0xA3D8

    def puesto(self, n):
        """X, Y y clase del puesto de una sala del cuartel (0x949C)."""
        return tuple(self.m[0x7EF2 + 3 * n:0x7EF2 + 3 * n + 3]) if n > 7 else (0, 0, 0)


_P = {}


def parte(c):
    if c not in _P:
        _P[c] = Parte(c)
    return _P[c]
