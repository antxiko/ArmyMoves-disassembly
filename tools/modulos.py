"""Los modulos de las dos cintas: nombre -> (cara, bloque, desde, hasta, org).

Los BIN de cada cara: screen (B3B0), grppe (9024), coppe/cospe (A988) y prppe/prspe (82DC). Cada listado va en la direccion
donde se ejecuta o se lee. El fichero grppe trae delante, en 0x9024-0x9087, el programa que lleva el resto a 0x4150, en la
RAM de la pagina 1: son dos listados, traslado (igual en las dos caras) y datos. Los cuatro ultimos bytes de grppe no los mueve
nadie; van al final del listado de datos, en 0x7FFF-0x8002, solo para que la cinta salga entera.
desde y hasta son posiciones dentro del fichero, sin contar la cabecera de seis bytes.
"""
MODULOS = {
    "pantalla":   ("a", 7,  0, None, 0xB3B0),
    "traslado":   ("a", 9,  0, 0x64, 0x9024),
    "datos_a":    ("a", 9,  0x64, None, 0x4150),
    "datos_b":    ("b", 9,  0x64, None, 0x4150),
    "motor_a":    ("a", 11, 0, None, 0xA988),
    "motor_b":    ("b", 11, 0, None, 0xA988),
    "programa_a": ("a", 13, 0, None, 0x82DC),
    "programa_b": ("b", 13, 0, None, 0x82DC),
}
# Los BIN de cada cara: nombre en la cinta, carga, fin, arranque y los listados que lo forman.
FICHEROS = {
    "a": [("screen", 0xB3B0, 0xD9B6, 0xCF08, ["pantalla"]), ("grppe ", 0x9024, 0xCF3A, 0x9024, ["traslado", "datos_a"]),
          ("coppe ", 0xA988, 0xDE1C, 0xA988, ["motor_a"]), ("prppe ", 0x82DC, 0xA987, 0x82DC, ["programa_a"])],
    "b": [("screen", 0xB3B0, 0xD9B6, 0xCF08, ["pantalla"]), ("grppe ", 0x9024, 0xCF3A, 0x9024, ["traslado", "datos_b"]),
          ("cospe ", 0xA988, 0xDE1C, 0xA988, ["motor_b"]), ("prspe ", 0x82DC, 0xA987, 0x82DC, ["programa_b"])],
}
BASIC = {"a": b"ARMY  ", "b": b"ARMY2 "}
SHA = {"a": "0f3396f36aeb54220138c3467d02f09bf897b0dab5d71a22e2947667540a9029",
       "b": "ef1f7718eccef4a66ffe081f303f6f7c0979e2f82ca8c749c26e508f9a394794"}
