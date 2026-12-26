"""Lo que dicen los listados, comprobado sin ejecutar el juego. Sin numpy ni PIL."""
import hashlib
import json
import os
import re
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import formatos as F  # noqa: E402
import monta_cintas  # noqa: E402
from modulos import MODULOS, SHA  # noqa: E402

A, B = F.parte("a"), F.parte("b")


def lee(*p):
    with open(os.path.join(RAIZ, *p), encoding="utf-8") as f:
        return f.read()


def crudo(m):
    with open(os.path.join(RAIZ, "work", m + ".raw"), "rb") as f:
        return f.read()


class Cinta(unittest.TestCase):
    def test_las_dos_cintas_se_montan(self):
        """Con los ficheros y los metadatos sale el sha256 de cada original. make verify lo hace con lo reensamblado."""
        import shutil
        import tempfile
        d = tempfile.mkdtemp(dir=os.path.join(RAIZ, "work"))
        try:
            for m in MODULOS:
                with open(os.path.join(d, m + ".bin"), "wb") as f:
                    f.write(crudo(m))
            for c in "ab":
                self.assertEqual(hashlib.sha256(monta_cintas.monta(c, d)).hexdigest(), SHA[c])
        finally:
            shutil.rmtree(d)

    def test_que_cambia_de_una_cara_a_otra(self):
        a, b = crudo("motor_a"), crudo("motor_b")
        dif = [0xA988 + i for i in range(len(a)) if a[i] != b[i]]
        self.assertEqual(len(dif), 685)
        self.assertEqual([x for x in dif if not 0xDACA <= x <= 0xDDED], [0xD69A])       # el cursor de INPUT

    def test_la_biblioteca_viaja_con_la_pantalla_de_carga(self):
        p, m = crudo("pantalla"), crudo("motor_a")
        for a, b in ((0xD163, 0xD1BC), (0xD1D0, 0xD221), (0xD229, 0xD47E), (0xD488, 0xD5CD)):
            self.assertEqual(p[a - 0xB3B0:b - 0xB3B0], m[a - 0xA988:b - 0xA988], hex(a))


class Listados(unittest.TestCase):
    def test_todo_explicado(self):
        for m, (_c, _b, _i, _f, org) in MODULOS.items():
            n = len(crudo(m))
            hecho = bytearray(n)
            for k, a, b in json.loads(lee("work", m + ".trace.json"))["blocks"]:
                if k == "c":
                    hecho[a - org:b - org] = b"\1" * (b - a)
            for ln in lee("src", m + ".notes").splitlines():
                if ln.startswith("D "):
                    a, b = (int(x, 0) for x in ln.split()[1:3])
                    hecho[max(0, a - org):b - org] = b"\1" * (min(b, org + n) - max(a, org))
            self.assertEqual(hecho.count(0), 0, m)

    def test_comentarios(self):
        for m, minimo in (("programa_a", 50), ("programa_b", 50), ("motor_a", 45), ("motor_b", 45), ("pantalla", 42)):
            ins = [x for x in lee("src", m + ".asm").splitlines() if re.match(r"^\t(?!defb|defw|org).*;[0-9a-f]{4}", x)]
            con = [x for x in ins if re.search(r";[0-9a-f]{4}\s+;", x)]
            self.assertGreaterEqual(100 * len(con) / len(ins), minimo, m)

    def test_ninguna_rutina_llamada_sin_nombre(self):
        for m in MODULOS:
            self.assertEqual(re.findall(r"call L_[0-9A-F]{4}", lee("src", m + ".asm")), [], m)


class Datos(unittest.TestCase):
    def test_los_dibujos_van_seguidos(self):
        for p, tabla, base, n, fin in ((A, 0x6A28, 0x4150, 52, 0x6A28), (B, 0x6D14, 0x4DA4, 56, 0x6D14)):
            a = p.w(tabla) + base
            for k in range(n):
                self.assertEqual(p.w(tabla + 2 * k) + base, a)
                a += 2 + p.m[a] * p.m[a + 1]
            self.assertEqual(a, fin)

    def test_las_salas_van_seguidas(self):
        a = 0x6FB3
        for n in range(36):
            self.assertEqual(B.w(0x7DD7 + 2 * n) + 0x6FB3, a)
            B.sala(n)
            a += B.m[a]
        self.assertEqual(a, 0x7DD7)

    def test_los_mapas(self):
        for f in range(4):
            m = A.mapa(f)
            self.assertEqual(len(m), 73)
            clase = {82: 1, 54: 2, 90: 2, 76: 3}
            cl = [clase.get(x[3], 0) for x in m]
            if f == 0:
                self.assertEqual((cl.count(3), cl.count(1), cl.count(2)), (10, 1, 0))   # huecos, edificio
            else:
                self.assertEqual((cl.count(2), cl[0]), (2, 2))                          # la salida y la llegada
                self.assertEqual([k for k, c in enumerate(cl) if c][1], 66 if f == 1 else 66)

    def test_la_clave(self):
        self.assertEqual(A.m[0x8532:0x8538], bytes.fromhex("215f9122b4ce"))              # clave = 0x915F
        self.assertEqual(0x915F, 37215)
        self.assertIn(bytes.fromhex("215f91"), bytes(B.m[0x869B:0x86AB]))
        for n in (37215, -28321, -93857, 0x915F, -0x6EA1):
            self.assertEqual(n & 0xFFFF, 0x915F)
        decimales = [s for n in range(100000) for s in (n, -n) if s & 0xFFFF == 0x915F]
        self.assertEqual(sorted(decimales), [-93857, -28321, 37215])                     # con cinco cifras no hay mas

    def test_restos(self):
        self.assertEqual(bytes(A.m[0xD229:0xD241]), b"DiNaMiCInsuficiente Ram+")
        # detras de cada programa quedan los bytes de grppe, que se carga en 0x9024
        for p, d, a in ((crudo("programa_a"), crudo("datos_a"), 0xA6DC), (crudo("programa_b"), crudo("datos_b"), 0xA8F6)):
            self.assertEqual(p[a - 0x82DC:], d[a - 0x9088:0xA988 - 0x9088])
        # llenar 768 bytes en 0x5800: los atributos del Spectrum
        self.assertEqual(bytes(B.m[0xA8E2:0xA8EB]), bytes.fromhex("2100580100 03cd84d1".replace(" ", "")))
        # el cargador del puerto serie llama a la BIOS extendida
        self.assertIn(bytes.fromhex("cdcaff"), bytes(A.m[0xD9B7:0xDACA]))
        self.assertIn(b"BAVPW", crudo("datos_a"))

    def test_canal_b_libre_en_la_cancion(self):
        for p in (A, B):
            a, n = 0xDACA, 0
            while p.w(a) != 0xFFFF:
                self.assertEqual(p.w(a + 2), 0)
                a, n = a + 8, n + 1
            self.assertEqual(n, 21 if p is A else 19)


if __name__ == "__main__":
    unittest.main()
