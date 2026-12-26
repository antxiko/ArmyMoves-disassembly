# Los dibujos

Dibujados con los bytes de la cinta (`tools/pintor.py`) y comparados con el juego ejecutado: las dos partes jugadas enteras, 4.804 pantallas, salen iguales byte a byte. Los nombres son lo que nos parecen: el juego solo tiene números.

## La primera parte

| | | | |
|---|---|---|---|
| jeep <img src="../imagenes/jeep.gif" alt="jeep"> | camión <img src="../imagenes/camion.gif" alt="camión"> | helicóptero, al avanzar <img src="../imagenes/helicoptero_avanza.gif" alt="helicóptero, al avanzar"> | helicóptero, quieto <img src="../imagenes/helicoptero_quieto.gif" alt="helicóptero, quieto"> |
| avión <img src="../imagenes/avion_tonel.gif" alt="avión"> | lanzador <img src="../imagenes/silo.gif" alt="lanzador"> | submarino <img src="../imagenes/submarino.png" alt="submarino"> | torre <img src="../imagenes/torre_vigia.png" alt="torre"> |
| explosión <img src="../imagenes/explosion.gif" alt="explosión"> | soldado <img src="../imagenes/soldado_final.gif" alt="soldado"> | misil hacia arriba <img src="../imagenes/misil_sube.png" alt="misil hacia arriba"> | misil <img src="../imagenes/misil_recto.png" alt="misil"> |
| disparo hacia abajo <img src="../imagenes/disparo_baja.png" alt="disparo hacia abajo"> | disparo <img src="../imagenes/disparo_izquierda.png" alt="disparo"> | bala <img src="../imagenes/bala.png" alt="bala"> | torre del desierto <img src="../imagenes/torre_desierto.png" alt="torre del desierto"> |
| edificio <img src="../imagenes/edificio.png" alt="edificio"> | baliza <img src="../imagenes/baliza.png" alt="baliza"> | pista <img src="../imagenes/pista.png" alt="pista"> | plataforma <img src="../imagenes/plataforma.png" alt="plataforma"> |
| nube <img src="../imagenes/nube.png" alt="nube"> | otra nube <img src="../imagenes/nube_grande.png" alt="otra nube"> | isla <img src="../imagenes/isla.png" alt="isla"> | isla con palmera <img src="../imagenes/isla_palmera.png" alt="isla con palmera"> |
| monte <img src="../imagenes/monte.png" alt="monte"> | matorral <img src="../imagenes/matorral.png" alt="matorral"> | planta <img src="../imagenes/planta.png" alt="planta"> |  |

## La segunda

| | | | |
|---|---|---|---|
| andar <img src="../imagenes/soldado_anda.gif" alt="andar"> | andar hacia el otro lado <img src="../imagenes/soldado_anda_izquierda.gif" alt="andar hacia el otro lado"> | saltar <img src="../imagenes/soldado_salta.png" alt="saltar"> | saltar hacia el otro lado <img src="../imagenes/soldado_salta_izquierda.png" alt="saltar hacia el otro lado"> |
| agacharse <img src="../imagenes/soldado_agachado.png" alt="agacharse"> | agacharse hacia el otro lado <img src="../imagenes/soldado_agachado_izquierda.png" alt="agacharse hacia el otro lado"> | lanzar <img src="../imagenes/soldado_granada.gif" alt="lanzar"> | lanzar hacia el otro lado <img src="../imagenes/soldado_granada_izquierda.gif" alt="lanzar hacia el otro lado"> |
| trepar <img src="../imagenes/soldado_escala.gif" alt="trepar"> | morir <img src="../imagenes/soldado_muere.gif" alt="morir"> | enemigo <img src="../imagenes/enemigo_anda.gif" alt="enemigo"> | enemigo hacia el otro lado <img src="../imagenes/enemigo_anda_izquierda.gif" alt="enemigo hacia el otro lado"> |
| enemigo abatido <img src="../imagenes/enemigo_muere.gif" alt="enemigo abatido"> | pájaro <img src="../imagenes/pajaro.gif" alt="pájaro"> | ojos <img src="../imagenes/ojos.gif" alt="ojos"> | vigía <img src="../imagenes/vigia.gif" alt="vigía"> |
| bandera <img src="../imagenes/bandera.gif" alt="bandera"> | teléfono <img src="../imagenes/telefono.gif" alt="teléfono"> | chimenea <img src="../imagenes/fuego.gif" alt="chimenea"> | puerta <img src="../imagenes/puerta.gif" alt="puerta"> |
| columna de agua <img src="../imagenes/columna_agua.gif" alt="columna de agua"> | estallido <img src="../imagenes/estallido.gif" alt="estallido"> | granada <img src="../imagenes/granada.png" alt="granada"> | bala <img src="../imagenes/bala_b.png" alt="bala"> |
| bala enemiga <img src="../imagenes/bala_enemiga.png" alt="bala enemiga"> |  |  |  |

[![las piezas](../imagenes/piezas_salas_peq.png)](../imagenes/piezas_salas.png)

*Las 45 piezas con las que se montan las 36 salas (0x4150 de `datos_b.asm`).*

## Sin sprites

El juego no usa ni un solo sprite. Todo se pinta en una copia de la pantalla que se vuelca entera en cada vuelta (0xAD13 de `motor_a.asm`), y cada dibujo lleva su silueta para no borrar lo de detrás.

## Las pantallas

![DINAMIC](../imagenes/rotulo_dinamic.png)

![el menú de la primera parte](../imagenes/menu_1.png)

![el de la segunda](../imagenes/menu_2.png)

![el de la segunda, con la clave ya dada](../imagenes/menu_2_con_clave.png)

*Los menús. Cuando ya se ha dado la clave, la opción A desaparece.*

![el marcador del jeep](../imagenes/marcador_1.png)

![el del helicóptero](../imagenes/marcador_2.png)

![el de la segunda parte](../imagenes/marcador_5.png)

*Los marcadores.*
