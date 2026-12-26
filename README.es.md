# Army Moves - desensamblado comentado

*(Also [in English](README.md).)*

El desensamblado comentado de **Army Moves** (Dinamic, 1987) para MSX, una cinta de dos caras, con una parte del juego en cada una.

- **100 %** del binario explicado: 28.515 bytes de código y 60.144 de datos con nombre; ni un byte sin asignar.
- **51,6 %** de las instrucciones comentadas, 1.580 rutinas y etiquetas.
- El listado reensambla en el volcado **byte a byte** (`make verify`).
- Las siete fases, con su mapa y jugadas enteras: [LAS FASES](docs/es/LAS-FASES.md).
- Las cinco claves que valen, el BASIC de dentro y otros hallazgos: [SECRETOS Y FALLOS](docs/es/SECRETOS-Y-FALLOS.md).
- El BASIC compilado, recuperado orden a orden en `src/programa_a.asm` y `src/programa_b.asm`.

La web: <https://antxiko.github.io/ArmyMoves-disassembly/es/>
(en inglés: <https://antxiko.github.io/ArmyMoves-disassembly/>).

## Rehacerlo

La imagen del original no se distribuye. Pon la tuya en la raíz como `armymoves_a.tsx` (sha1 `f0a89e47...`) y ejecuta `make`. Los detalles están en [POR DENTRO](docs/es/POR-DENTRO.md).

## Legal

El juego es de sus titulares. La licencia de `LICENSE` cubre solo las herramientas, los comentarios, el análisis y la documentación. Lee [AVISO-LEGAL.md](AVISO-LEGAL.md).
