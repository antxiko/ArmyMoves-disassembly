# Under the hood

## Rebuilding the tapes

The tapes are not distributed. With yours in the root as `armymoves_a.tsx` and `armymoves_b.tsx` (50,011 bytes each; the first one, sha1 `f0a89e47696f225728f66d143124b4164ea94e5a`):

    make              # trace, listings, the tapes put together byte by byte and checks
    make test         # the tests of the listing
    make test_juego   # the tests of the game (they need gcc and an MSX BIOS)
    make imagenes     # the pictures (needs PIL)
    make gif          # the games played and the GIFs
    make sonidos      # the MP3s (needs lameenc)
    make coteja       # what is drawn against what is run
    make web          # the pages, with Jekyll

`make verify` reassembles the eight listings, puts both tapes back together with them and compares all of them with the originals.

## The figures

| | |
|---|---|
| bytes in the eight listings | 88,659 |
| of which, code | 28,515 |
| and data, all named | 60,144 |
| unidentified bytes | 0 |
| instructions | 13,740 |
| commented instructions | 7,083 (51.6%) |
| routines and labels | 1,580 |

The engine is almost the same on both sides, so it counts twice: only 685 bytes change, the song and the effects.

The pace comes from counting cycles on our emulator, at 50 Hz: it has not been compared with an MSX.

## The tape

Both sides have the same shape.

| File | Addresses | Listing | What it is |
|---|---|---|---|
| ARMY or ARMY2 | text | `cargador.bas` | the loader |
| screen | 0xB3B0-0xD9B6 | `pantalla.asm` | the loading screen |
| grppe | 0x9024-0xCF3A | `traslado.asm`, `datos_a.asm` and `datos_b.asm` | the drawings, the maps and the rooms |
| coppe or cospe | 0xA988-0xDE1C | `motor_a.asm` and `motor_b.asm` | the drawing engine and the sound |
| prppe or prspe | 0x82DC-0xA987 | `programa_a.asm` and `programa_b.asm` | the game |

Each side takes some eight and a half minutes to load, adding up the length of its blocks.

## BASIC and assembler

The game is written in compiled BASIC; the engine, in assembler.

| In the engine | |
|---|---|
| `pinta_dibujo`, from the BASIC | places a drawing in steps of half a character (0xABF2) |
| 0xAC27 and 0xAC73 | keep and restore what is underneath |
| 0xAD13 | dumps the game window to the screen |
| 0xB06E | makes the ground run |
| 0xD48B | the music, on the interrupt |
| 0xDE13 | the keys chosen |

The BASIC often **changes itself**: it uses POKE to modify the engine's instructions so that it paints with colour or without (0xAB5A).

| In the program of the first part | |
|---|---|
| `mira_clave` (0x8B91) | whether to show the code |
| `tiro_nuevo_heli` (0x8F01) | the helicopter's shots |
| `vehiculo_en_hueco` (0x9332) | the jeep and the gaps |
| `clase_de_objeto` (0x9663) | what kind of object comes in |
| `toca_plataforma` (0x97B6) | the landing |
| `saca_enemigo` (0x9C73) | when an enemy comes out |
| `sortea_jeep` (0x9D28) | truck or helicopter |
| `mueve_camion` (0x9D93) | the trucks jump |
| `avanza_mapa_si` (0xA57F) | the map moves on |

## The maps

- **The jeep and helicopter phases** are lists of 73 objects: when each one comes in, at what height and at what speed it crosses (0x7632 in `datos_a.asm`). The clouds go slower than the ground.
- **The rooms** are lists of pieces, which also say what you bump into (0x6FB3 in `datos_b.asm`).
