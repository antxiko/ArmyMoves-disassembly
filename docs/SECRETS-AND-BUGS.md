# Secrets and bugs

Found by reading the listing and checked by running the game, except where stated.

## The code, and four more

The second part opens with the number the first one gives: **37215**. It is always the same, and it is checked with a single comparison (0x869B in `programa_b.asm`).

![the right code](imagenes/clave_buena.gif)

But **four more work**: `-28321`, `-93857`, `&915F` and `&-6EA1`. The routine that reads the number accepts a minus sign, does not notice if the number is too big and, if it starts with `&`, reads it as hexadecimal (0xD6A5 and 0xD658 in `motor_b.asm`). To the computer, all five are the same. We typed them in and it accepts them all.

![the wrong code](imagenes/clave_mala.gif)

*At the fifth mistake, LO SIENTO TE HAS PASADO ("sorry, you have gone too far"), and the computer restarts.*

## It is written in BASIC

The whole game, except for the drawings and the sound, **is a BASIC program put through a compiler**. It shows because each statement always leaves the same mark in the machine code, and thanks to that `tools/basic.py` reads it back. The listings carry the recovered BASIC alongside:

    ld hl,(0ceceh)
    ex de,hl
    ld hl,0915fh
    xor a
    sbc hl,de
    jp z,clave_buena      ; IF clave = 0x915F GOTO clave_buena

The names are ours, but the statement is theirs. The tape does not say which compiler they used.

## DiNaMiC, the magic word

To find out whether there is memory somewhere, the game writes the word **DiNaMiC** there and looks to see if it has stayed (0xD453).

## The bird that keeps giving points

A bird cannot be killed. Each bullet that hits it is worth 550 points, lifts it a little and on it flies (0x8BE4 in `programa_b.asm`).

## The smoke that was meant to be grey

When a soldier dies, the program wants to change the colour of the smoke, but writes it wherever a variable **nobody has filled in** says (0x967A in `programa_b.asm`). It is zero, and at address zero lies the computer's fixed memory: nothing happens, and the smoke comes out blue.

## The stains on the fence

In room 19, so that the soldier can pass behind a stone, that stone is painted again. One row of colour too many is painted, and yellow squares appear on the fence (0xA755 in `programa_b.asm`). They can be seen at the end of the GIF of phase 6.

## The music cuts the effects

Every time the song goes from one piece to the next, it wipes out whatever effect was sounding (0xBABD in `motor_a.asm`).

## Left behind on the tape

![unused bullet](imagenes/bala_sin_uso.png) ![another unused bullet](imagenes/bala_b_sin_uso.png) ![unused grenade](imagenes/granada_sin_uso.png)

*Two bullets and a grenade that never appear.*

- A piece of a program that receives data **through the serial port** (0xD9B7 in `motor_a.asm`). We suppose that is how they passed the game to the MSX from another computer.
- A scrap of another program, with the letters `BAVPW`, that looks like MSX-DOS (0x7D18 in `datos_a.asm`). That is a guess too.
- A statement that fills the exact place where the **Spectrum** keeps the colours of its screen (0xA8DB in `programa_b.asm`). On the MSX there is nothing there.

## The other editions

We compared the other tapes, without running them.

- **Imagine's English one** changes the texts, the words on the panel and the drawing of the title. The code is the same.
- **Summit's** are Imagine's with another loader. One of the copies around has that loader cut short: it is 147 bytes long and the MSX expects 256, so it should not load. We deduce this, we have not tried it.
