# Secretos y fallos

Encontrados leyendo el listado y comprobados ejecutando el juego, salvo donde se dice.

## La clave, y otras cuatro

La segunda parte se abre con el número que da la primera: **37215**. Es siempre el mismo, y se comprueba con una sola comparación (0x869B de `programa_b.asm`).

![la clave buena](../imagenes/clave_buena.gif)

Pero **valen cuatro más**: `-28321`, `-93857`, `&915F` y `&-6EA1`. La rutina que lee el número admite signo menos, no se da cuenta si el número es demasiado grande y, si empieza por `&`, lo lee en hexadecimal (0xD6A5 y 0xD658 de `motor_b.asm`). Para el ordenador, los cinco son el mismo. Los hemos tecleado y los acepta todos.

![la clave mala](../imagenes/clave_mala.gif)

*A la quinta equivocación, LO SIENTO TE HAS PASADO, y el ordenador se reinicia.*

## Está escrito en BASIC

Todo el juego, menos los dibujos y el sonido, **es un programa en BASIC pasado por un compilador**. Se nota porque cada orden deja siempre la misma huella en el código máquina, y gracias a eso `tools/basic.py` la vuelve a leer. Los listados llevan al lado el BASIC recuperado:

    ld hl,(0ceceh)
    ex de,hl
    ld hl,0915fh
    xor a
    sbc hl,de
    jp z,clave_buena      ; IF clave = 0x915F GOTO clave_buena

Los nombres son nuestros, pero la orden es la suya. Qué compilador usaron, la cinta no lo dice.

## DiNaMiC, la palabra mágica

Para saber si hay memoria en un sitio, el juego escribe en él la palabra **DiNaMiC** y mira si se ha quedado (0xD453).

## El pájaro que da puntos sin parar

A un pájaro no se le puede matar. Cada bala que le da vale 550 puntos, lo sube un poco y él sigue volando (0x8BE4 de `programa_b.asm`).

## El humo que iba a ser gris

Al morir un soldado, el programa quiere cambiar el color del humo, pero lo escribe donde diga una variable que **nadie ha rellenado** (0x967A de `programa_b.asm`). Vale cero, y en la dirección cero está la memoria fija del ordenador: no pasa nada, y el humo sale azul.

## Las manchas de la valla

En la sala 19, para que el soldado pase por detrás de una piedra, esa piedra se vuelve a pintar. Se pinta una fila de color de más, y aparecen casillas amarillas en la valla (0xA755 de `programa_b.asm`). Se ven al final del GIF de la fase 6.

## La música corta los efectos

Cada vez que la canción pasa de un trozo a otro, borra el efecto que estuviera sonando (0xBABD de `motor_a.asm`).

## Lo que se quedó por la cinta

![bala sin usar](../imagenes/bala_sin_uso.png) ![otra bala sin usar](../imagenes/bala_b_sin_uso.png) ![granada sin usar](../imagenes/granada_sin_uso.png)

*Dos balas y una granada que no salen nunca.*

- Un trozo de un programa que recibe datos **por el puerto serie** (0xD9B7 de `motor_a.asm`). Suponemos que así pasaban el juego al MSX desde otro ordenador.
- Un pedazo de otro programa, con las letras `BAVPW`, que parece del MSX-DOS (0x7D18 de `datos_a.asm`). También es una suposición.
- Una orden que rellena el sitio exacto donde el **Spectrum** guarda los colores de su pantalla (0xA8DB de `programa_b.asm`). En el MSX no hay nada ahí.

## Las otras ediciones

Hemos comparado las otras cintas, sin ejecutarlas.

- **La inglesa de Imagine** cambia los textos, los rótulos del marcador y el dibujo del título. La clave es la misma.
- **Las de Summit** son la de Imagine con otro cargador. Una de las copias que circulan tiene ese cargador cortado: mide 147 bytes y el MSX espera 256, así que no debería cargar. Eso lo deducimos, no lo hemos probado.
