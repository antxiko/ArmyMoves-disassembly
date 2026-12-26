# Por dentro

## Rehacer las cintas

Las cintas no se distribuyen. Con las tuyas en la raíz como `armymoves_a.tsx` y `armymoves_b.tsx` (50.011 bytes cada una; la primera, sha1 `f0a89e47696f225728f66d143124b4164ea94e5a`):

    make              # trazado, listados, las cintas montadas byte a byte y comprobaciones
    make test         # las pruebas del listado
    make test_juego   # las pruebas del juego (necesitan gcc y una BIOS de MSX)
    make imagenes     # las imágenes (necesita PIL)
    make gif          # las partidas y los GIF
    make sonidos      # los MP3 (necesita lameenc)
    make coteja       # lo dibujado contra lo ejecutado
    make web          # las páginas, con Jekyll

`make verify` reensambla los ocho listados, vuelve a montar las dos cintas con ellos y las compara enteras con las originales.

## Las cifras

| | |
|---|---|
| bytes en los ocho listados | 88.659 |
| de ellos, código | 28.515 |
| y datos, con nombre | 60.144 |
| bytes sin identificar | 0 |
| instrucciones | 13.740 |
| instrucciones comentadas | 7.083 (51,6 %) |
| rutinas y etiquetas | 1.580 |

El motor es casi el mismo en las dos caras, así que en la cuenta sale dos veces: solo cambian 685 bytes, la canción y los efectos.

El ritmo sale de contar ciclos en nuestro emulador, a 50 Hz: no está comparado con un MSX.

## La cinta

Las dos caras tienen la misma forma.

| Fichero | Direcciones | Listado | Qué es |
|---|---|---|---|
| ARMY o ARMY2 | texto | `cargador.bas` | el cargador |
| screen | 0xB3B0-0xD9B6 | `pantalla.asm` | la pantalla de carga |
| grppe | 0x9024-0xCF3A | `traslado.asm`, `datos_a.asm` y `datos_b.asm` | los dibujos, los mapas y las salas |
| coppe o cospe | 0xA988-0xDE1C | `motor_a.asm` y `motor_b.asm` | el motor de dibujos y el sonido |
| prppe o prspe | 0x82DC-0xA987 | `programa_a.asm` y `programa_b.asm` | el juego |

Cada cara tarda unos ocho minutos y medio en cargar, sumando lo que duran sus bloques.

## BASIC y ensamblador

El juego está escrito en BASIC compilado; el motor, en ensamblador.

| En el motor | |
|---|---|
| `pinta_dibujo`, desde el BASIC | coloca un dibujo de medio en medio carácter (0xABF2) |
| 0xAC27 y 0xAC73 | guardan y reponen lo que hay debajo |
| 0xAD13 | vuelca la ventana de juego a la pantalla |
| 0xB06E | hace correr el suelo |
| 0xD48B | la música, por interrupción |
| 0xDE13 | las teclas elegidas |

El BASIC **se cambia a sí mismo** a menudo: modifica con POKE las instrucciones del motor para que pinte con color o sin él (0xAB5A).

| En el programa de la primera parte | |
|---|---|
| `mira_clave` (0x8B91) | si toca enseñar la clave |
| `tiro_nuevo_heli` (0x8F01) | los disparos del helicóptero |
| `vehiculo_en_hueco` (0x9332) | el jeep y los huecos |
| `clase_de_objeto` (0x9663) | qué clase de objeto entra |
| `toca_plataforma` (0x97B6) | el aterrizaje |
| `saca_enemigo` (0x9C73) | cuándo sale un enemigo |
| `sortea_jeep` (0x9D28) | camión o helicóptero |
| `mueve_camion` (0x9D93) | los camiones saltan |
| `avanza_mapa_si` (0xA57F) | el mapa avanza |

## Los mapas

- **Las fases del jeep y del helicóptero** son listas de 73 objetos: cuándo entra cada uno, a qué altura y a qué velocidad cruza (0x7632 de `datos_a.asm`). Las nubes van más despacio que el suelo.
- **Las salas** son listas de piezas, y de paso dicen con qué se choca (0x6FB3 de `datos_b.asm`).
