# The pictures

Drawn from the tape's bytes (`tools/pintor.py`) and compared with the running game: both parts played in full, 4,804 screens, come out identical byte by byte. The names are what they look like to us: the game only has numbers.

## The first part

| | | | |
|---|---|---|---|
| jeep <img src="imagenes/jeep.gif" alt="jeep"> | truck <img src="imagenes/camion.gif" alt="truck"> | helicopter, advancing <img src="imagenes/helicoptero_avanza.gif" alt="helicopter, advancing"> | helicopter, still <img src="imagenes/helicoptero_quieto.gif" alt="helicopter, still"> |
| plane <img src="imagenes/avion_tonel.gif" alt="plane"> | launcher <img src="imagenes/silo.gif" alt="launcher"> | submarine <img src="imagenes/submarino.png" alt="submarine"> | tower <img src="imagenes/torre_vigia.png" alt="tower"> |
| explosion <img src="imagenes/explosion.gif" alt="explosion"> | soldier <img src="imagenes/soldado_final.gif" alt="soldier"> | missile, upwards <img src="imagenes/misil_sube.png" alt="missile, upwards"> | missile <img src="imagenes/misil_recto.png" alt="missile"> |
| shot, downwards <img src="imagenes/disparo_baja.png" alt="shot, downwards"> | shot <img src="imagenes/disparo_izquierda.png" alt="shot"> | bullet <img src="imagenes/bala.png" alt="bullet"> | desert tower <img src="imagenes/torre_desierto.png" alt="desert tower"> |
| building <img src="imagenes/edificio.png" alt="building"> | beacon <img src="imagenes/baliza.png" alt="beacon"> | pad <img src="imagenes/pista.png" alt="pad"> | platform <img src="imagenes/plataforma.png" alt="platform"> |
| cloud <img src="imagenes/nube.png" alt="cloud"> | another cloud <img src="imagenes/nube_grande.png" alt="another cloud"> | island <img src="imagenes/isla.png" alt="island"> | island with a palm tree <img src="imagenes/isla_palmera.png" alt="island with a palm tree"> |
| hill <img src="imagenes/monte.png" alt="hill"> | scrub <img src="imagenes/matorral.png" alt="scrub"> | plant <img src="imagenes/planta.png" alt="plant"> |  |

## The second

| | | | |
|---|---|---|---|
| walking <img src="imagenes/soldado_anda.gif" alt="walking"> | walking the other way <img src="imagenes/soldado_anda_izquierda.gif" alt="walking the other way"> | jumping <img src="imagenes/soldado_salta.png" alt="jumping"> | jumping the other way <img src="imagenes/soldado_salta_izquierda.png" alt="jumping the other way"> |
| crouching <img src="imagenes/soldado_agachado.png" alt="crouching"> | crouching the other way <img src="imagenes/soldado_agachado_izquierda.png" alt="crouching the other way"> | throwing <img src="imagenes/soldado_granada.gif" alt="throwing"> | throwing the other way <img src="imagenes/soldado_granada_izquierda.gif" alt="throwing the other way"> |
| climbing <img src="imagenes/soldado_escala.gif" alt="climbing"> | dying <img src="imagenes/soldado_muere.gif" alt="dying"> | enemy <img src="imagenes/enemigo_anda.gif" alt="enemy"> | enemy the other way <img src="imagenes/enemigo_anda_izquierda.gif" alt="enemy the other way"> |
| enemy shot <img src="imagenes/enemigo_muere.gif" alt="enemy shot"> | bird <img src="imagenes/pajaro.gif" alt="bird"> | eyes <img src="imagenes/ojos.gif" alt="eyes"> | lookout <img src="imagenes/vigia.gif" alt="lookout"> |
| flag <img src="imagenes/bandera.gif" alt="flag"> | telephone <img src="imagenes/telefono.gif" alt="telephone"> | fireplace <img src="imagenes/fuego.gif" alt="fireplace"> | door <img src="imagenes/puerta.gif" alt="door"> |
| column of water <img src="imagenes/columna_agua.gif" alt="column of water"> | blast <img src="imagenes/estallido.gif" alt="blast"> | grenade <img src="imagenes/granada.png" alt="grenade"> | bullet <img src="imagenes/bala_b.png" alt="bullet"> |
| enemy bullet <img src="imagenes/bala_enemiga.png" alt="enemy bullet"> |  |  |  |

[![the pieces](imagenes/piezas_salas_peq.png)](imagenes/piezas_salas.png)

*The 45 pieces the 36 rooms are built from (0x4150 in `datos_b.asm`).*

## No sprites

The game does not use a single sprite. Everything is painted on a copy of the screen that is dumped whole on each pass (0xAD13 in `motor_a.asm`), and each drawing carries its outline so as not to wipe out what is behind.

## The screens

![DINAMIC](imagenes/rotulo_dinamic.png)

![the menu of the first part](imagenes/menu_1.png)

![that of the second](imagenes/menu_2.png)

![that of the second, with the code already given](imagenes/menu_2_con_clave.png)

*The menus. Once the code has been given, option A disappears.*

![the jeep's panel](imagenes/marcador_1.png)

![the helicopter's](imagenes/marcador_2.png)

![that of the second part](imagenes/marcador_5.png)

*The panels.*
