# The sound

The MP3s come from running the game and synthesising what it writes to the sound chip (`tools/sonidos.py`): they are not recorded from an MSX.

| The music | |
|---|---|
| First part (0xDACA) | <audio controls src="audio/musica_parte1.mp3"></audio> |
| Second part (0xDACA) | <audio controls src="audio/musica_parte2.mp3"></audio> |

Each part has its own, and it plays during the game as well. It uses two of the chip's three channels; the other is left free for the effects.

| The effects of the first part | |
|---|---|
| Shot (0x8EB8) | <audio controls src="audio/p1_disparo.mp3"></audio> |
| A plane's roll (0x9F7B) | <audio controls src="audio/p1_avion.mp3"></audio> |
| Jump, and extra life (0x9366) | <audio controls src="audio/p1_salto_y_vida_extra.mp3"></audio> |
| Explosion (0x9215) | <audio controls src="audio/p1_explosion.mp3"></audio> |
| The points for landing (0x8C2C) | <audio controls src="audio/p1_prima.mp3"></audio> |
| A key chosen (0x87B7) | <audio controls src="audio/p1_tecla_definida.mp3"></audio> |

| Those of the second | |
|---|---|
| Jump (0x8E50) | <audio controls src="audio/p2_salto.mp3"></audio> |
| Shot (0x91BC) | <audio controls src="audio/p2_disparo.mp3"></audio> |
| Throwing a grenade (0x8D23) | <audio controls src="audio/p2_lanza_granada.mp3"></audio> |
| Blast (0x8F69) | <audio controls src="audio/p2_estallido.mp3"></audio> |
| A soldier shot (0x8C90) | <audio controls src="audio/p2_enemigo_muerto.mp3"></audio> |
| A bullet in the bird (0x8BFA) | <audio controls src="audio/p2_bala_en_el_pajaro.mp3"></audio> |
| Dying (0x8ECE) | <audio controls src="audio/p2_muerte.mp3"></audio> |
| The ending (0x898B) | <audio controls src="audio/p2_final.mp3"></audio> |
