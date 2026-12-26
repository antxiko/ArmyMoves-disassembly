"""El juego ejecutado contra lo que dicen el listado y los dibujos. Necesita numpy, PIL, gcc la primera vez y la BIOS de un MSX1 (MSX_BIOS)."""
import os
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import coteja  # noqa: E402
import formatos as F  # noqa: E402
import pintor as P  # noqa: E402
import sonidos  # noqa: E402
from maquina import HZ, Maquina  # noqa: E402
from partida import BUCLE, BUCLE_MENU, ESPERA, Juego, desde_fase, guion, juega, segunda_parte  # noqa: E402
from z80run import Z80  # noqa: E402

_ENTERA = {}


def entera(c):
    if c not in _ENTERA:
        _ENTERA[c] = coteja.entera(c)
    return _ENTERA[c]


class Emulador(unittest.TestCase):
    def test_carga(self):
        """La BIOS arranca, RUN"CAS:" lee la cinta y todo queda donde dice formatos.py."""
        for c in "ab":
            g = Maquina().carga(c)
            m = F.parte(c).m
            self.assertEqual([a for a in range(0x4150, 0x7FFF) if g.mem[a] != m[a]], [])
            # en el bufer de patrones ha estado la pila del BASIC
            self.assertEqual([a for a in range(0x82DC, 0xDE1D) if g.mem[a] != m[a] and not 0xBC66 <= a < 0xC896], [])
            self.assertEqual(g.leidos, sum(len(b) for b in g.bloques))

    def test_los_dos_z80_van_igual(self):
        """60 llamadas de una partida (dibujos, choques, franjas y sala entera) en el Z80 de C y en el de Python: la misma memoria."""
        for c, sitios in (("a", (0xA988, 0xAE38, 0xB083, 0xB10D, 0xA991)), ("b", (0xA988, 0xAE38, 0xA991))):
            g = desde_fase(2) if c == "a" else segunda_parte()
            for n in range(30):
                pc = g.hasta_pc(*sitios)
                sp, ret = g.z.sp, g.w(g.z.sp)
                q = Z80()
                q.mem[:] = bytes(g.mem)
                q.mem[:0x4000] = bytes(g.rom[:0x4000])
                for r in "abcdehl":
                    setattr(q, r, getattr(g.z, r))
                q.f, q.ix, q.iy, q.sp = g.z.f, g.z.ix, g.z.iy, sp
                g.z.iff, prox = 0, g._v["prox_cuadro"].value
                g._v["prox_cuadro"].value = 1 << 60
                g.hasta_pc(ret)
                q.corre_hasta(pc, ret)
                self.assertEqual((q.sp & 0xFFFF, q.a, q.hl if hasattr(q, "hl") else q.h << 8 | q.l), (g.z.sp, g.z.a, g.z.h << 8 | g.z.l), hex(pc))
                self.assertEqual(bytes(q.mem[0x4000:sp - 64]), bytes(g.mem[0x4000:sp - 64]), hex(pc))
                g._v["prox_cuadro"].value, g.z.iff = max(prox, g.ciclos), 1


class Dibujos(unittest.TestCase):
    def test_pantallas_fijas(self):
        self.assertEqual(set(str(v) for v in coteja.menus().values()), {"(0, 0)", "0"})

    def test_la_primera_parte_entera(self):
        n, mal, dib, fin, _v = entera("a")
        self.assertGreater(n, 2700)
        self.assertGreater(dib, 10000)
        self.assertEqual((mal, fin), ([], "menu"))

    def test_la_segunda_parte_entera(self):
        n, mal, dib, fin, _v = entera("b")
        self.assertGreater(n, 1900)
        self.assertEqual((mal, fin), ([], "menu"))

    def test_las_36_salas(self):
        """Cada sala, montada por 0xA398, contra el pintor: los 3.510 bytes de los buferes y la lista de choques."""
        g = segunda_parte()
        f = g.guarda()
        for n in range(36):
            g.vuelve(f)
            g.cambia("sala", n)
            g.llama(0xA398)
            v, ch = P.sala(n)
            self.assertEqual(bytes(g.mem[0xBC66:0xBC66 + 3120]), bytes(v.pat), n)
            self.assertEqual(bytes(g.mem[0xC896:0xC896 + 390]), bytes(v.col), n)
            a, los = 0x7EDE, []
            while g.mem[a] != 0xFF:
                los.append(tuple(g.mem[a:a + 5]))
                a += 5
            self.assertEqual(los, ch, n)

    def test_los_cuatro_fondos(self):
        g = desde_fase(1)
        f = g.guarda()
        for n in range(4):
            g.vuelve(f)
            g.cambia("fase", n)
            g.llama(0x880C)
            g.llama(0xA288)
            v = P.fondo(n)
            self.assertEqual((bytes(g.mem[0xBC66:0xBC66 + 3120]), bytes(g.mem[0xC896:0xC896 + 390])), (bytes(v.pat), bytes(v.col)), n)

    def test_sitio_de_cada_objeto_en_los_mapas(self):
        """tools/mapas.py calcula en que vuelta cruza cada objeto el centro de la ventana; jugando, lo cruza en esa."""
        import mapas
        for f in range(4):
            g = desde_fase(f + 1)
            antes, visto = {}, []
            for t in guion("fase%d" % (f + 1)):
                if g.vuelta(*t) != "bucle":
                    break
                k = g.sitioMapa * 10 + g.pasoMapa
                for n in range(4):
                    o = g.mem[0x75EC + 8 * n:0x75EC + 8 * n + 8]
                    if o[5]:
                        x = mapas.signo(o[2]) if o[2] > 128 else o[2]
                        v = antes.get(n)
                        if v and v[0] == (o[6], o[1], o[7]) and abs(v[1] - x) < 4 and (v[1] - 30) * (x - 30) <= 0 and v[1] != 30:
                            visto.append((o[6], o[1], k))
                        antes[n] = ((o[6], o[1], o[7]), x)
            pred = [(d, y, t + (30 - x) / v) for _k, t, x, y, d, v, _m in mapas.sitios(f) if (30 - x) / v > 0]
            self.assertGreater(len(visto), 20)
            for d, y, k in visto:
                self.assertTrue(any(d == a and y == b and abs(k - c) <= 1.5 for a, b, c in pred), (f, d, y, k))

    def test_dibujos_que_no_salen(self):
        """Los que el listado da por no pedidos no se pintan en ninguna de las dos partidas enteras."""
        for c, nums in (("a", (40,)), ("b", (14, 110))):
            vis = entera(c)[4]
            for n in nums:
                self.assertNotIn(F.parte(c).dibujo(n), vis)


class Reglas(unittest.TestCase):
    def test_claves(self):
        for t, ok in (("37215", True), ("-28321", True), ("-93857", True), ("&915F", True), ("&-6EA1", True), ("28321", False), ("12345", False)):
            self.assertEqual(Juego("b").da_clave(t), ok, t)

    def test_cinco_intentos(self):
        g = Juego("b")
        for n in range(5):
            self.assertFalse(g.da_clave("11111"))
            g.teclea("z")
            if n < 4:
                g.hasta_pc(BUCLE_MENU["b"])
        g.teclea("z")
        g.hasta_pc(0x0000)                                    # arranca de nuevo el MSX

    def test_sin_clave_no_se_juega(self):
        g = Juego("b")
        g.pulsa("3")
        for _ in range(20):
            self.assertEqual(g.hasta_pc(BUCLE["b"], BUCLE_MENU["b"]), BUCLE_MENU["b"])

    def test_la_primera_parte_ensenia_la_clave(self):
        g = desde_fase(4)
        vistos = []
        for t in guion("fase4"):
            r = g.vuelta(*t)
            if r == "espera":
                p = F.parte("a")
                s = P.Pantalla()
                s.texto(p, 5, 10, "CODIGO DE ACCESO: 37215", 0xF1)
                a = 10 * 256 + 5 * 8
                vistos.append(bytes(g.vram[a:a + 23 * 8]) == bytes(s.pat[a:a + 23 * 8]))
                break
        self.assertEqual(vistos, [True])

    def test_vidas_y_puntos(self):
        g = desde_fase(1)
        self.assertEqual((g.vidas - 48, g.palabra("gasolina")), (5, 7590))
        self.assertEqual(segunda_parte().vidas - 48, 9)
        g = desde_fase(2)
        while g.puntos() < 25000:
            v = g.vidas
            g.vuelta(*GUION2.pop(0))
        self.assertEqual(g.vidas, v + 1)                                     # una vida al pasar de 25.000

    def test_hueco(self):
        """Sin tocar nada, el jeep cae por el primer hueco."""
        g = desde_fase(1)
        n = 0
        while g.vidas == 53:
            g.vuelta()
            n += 1
        self.assertLess(n, 60)
        self.assertGreater(g.vidas, 51)

    def test_salto_del_jeep(self):
        g = desde_fase(1)
        ys = [g.vehY]
        g.vuelta("arriba")
        while g.salto:
            g.vuelta()
            ys.append(g.vehY)
        g.vuelta()
        ys.append(g.vehY)
        self.assertEqual((ys[0], ys[-1], len(ys)), (48, 48, 17))
        self.assertEqual(min(ys), 48 - sum(256 - F.parte("a").m[0x7620 + k] for k in range(15) if F.parte("a").m[0x7620 + k] > 127))

    def test_ritmo(self):
        """Segundos por vuelta, con lo que haya en pantalla."""
        for f, lo, hi in ((lambda: desde_fase(1), 0.13, 0.19), (lambda: desde_fase(2), 0.13, 0.19), (segunda_parte, 0.08, 0.13)):
            g = f()
            c = g.ciclos
            for _ in range(20):
                g.vuelta()
            v = (g.ciclos - c) / 20 / HZ
            self.assertTrue(lo < v < hi, v)

    def test_el_humo_no_cambia_de_color(self):
        """0x967A escribe el color del humo donde diga 0xCF46, que vale siempre 0: la ROM. El humo sale con el color de los soldados."""
        g, veces = segunda_parte(), 0
        for t in guion("parte2")[:900]:
            r = g.vuelta(*t)
            while r == "espera":
                r = g.pasa_espera()
            self.assertEqual(g.palabra("punteroSinPoner"), 0)
            for k in range(3):
                veces += g.mem[0xCFD0 + 13 * k + 6] > 1
        self.assertGreater(veces, 5)

    def test_mancha_de_la_sala_19(self):
        """0xA755 pinta una fila de color de mas, fuera del bufer: al andar quedan manchas del color 0xB1 en la valla."""
        g = segunda_parte()
        for t in guion("parte2"):
            r = g.vuelta(*t)
            while r == "espera":
                r = g.pasa_espera()
            if g.sala == 19 and 20 < g.solX < 60:
                break
        lim = P.sala(19)[0].col
        fuera = [q for q in range(390) if g.mem[0xC896 + q] != lim[q]]
        self.assertGreater(len(fuera), 4)
        self.assertEqual({g.mem[0xC896 + q] for q in fuera}, {0xB1})


class Sonido(unittest.TestCase):
    def test_canciones(self):
        self.assertAlmostEqual(len(sonidos.cancion("a")) / 50.16, 37.7, delta=0.3)
        self.assertAlmostEqual(len(sonidos.cancion("b")) / 50.16, 26.2, delta=0.3)

    def test_efectos(self):
        for c in "ab":
            for n in sonidos.EFECTOS[c]:
                cu = sonidos.efecto(c, n)
                self.assertTrue(any(r == 9 and v for f in cu for r, v in f), (c, n))   # todos por el canal B

    def test_la_cancion_corta_los_efectos(self):
        """0xBAB1 pasa siempre por 0xBAB4, que borra 0xBBFB: al cambiar de trozo se acaba el efecto que hubiera."""
        g = Juego("a", "partida")
        g.hasta_pc(0xBAC0)
        self.assertEqual(g.mem[0xBBFB], 0)


GUION2 = guion("fase2")

if __name__ == "__main__":
    unittest.main()
