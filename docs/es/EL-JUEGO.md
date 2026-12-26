# El juego

![la pantalla de carga](../imagenes/portada.png)

*La pantalla de carga (0xB3B0 de `pantalla.asm`). La firma J. Cubedo.*

Una misión en siete fases, repartida en **las dos caras de la cinta**. En la primera se conduce: un jeep por un puente lleno de huecos y un helicóptero sobre el desierto, el mar y la selva. Al acabarla, el juego da un número. La segunda cara pide ese número para dejar jugar el resto, a pie: la selva, el cuartel y, dentro, la caja fuerte.

![el menú](../imagenes/menu_1.gif)

*El menú, por el que se pasean los enemigos.*

## Las teclas

| | Teclado | Joystick |
|---|---|---|
| Moverse | Q, A, O y P (arriba, abajo, izquierda y derecha) | palanca |
| Fuego 1 | CAPS | espacio |
| Fuego 2 | espacio | botón |
| Reiniciar | 9 | 9 |
| Pausa | 0 | 0 |

La opción 1 del menú, además de elegir el teclado, **pide las ocho teclas una a una**. La M quita y pone la música, también jugando.

![elegir las teclas](../imagenes/define_teclas.gif)

## El jeep

![un camión](../imagenes/fase1_camion.gif)

![un helicóptero](../imagenes/fase1_helicoptero.gif)

Q salta los huecos. El fuego 2 dispara hacia arriba, contra los helicópteros; el fuego 1, hacia delante, contra los camiones, que también saltan.

![el jeep se hunde](../imagenes/fase1_se_hunde.gif)

*Caer por un hueco.*

## El helicóptero

![aviones](../imagenes/fase2_aviones.gif)

![un avión de frente](../imagenes/fase2_avion_de_frente.gif)

![un lanzador](../imagenes/fase2_silo.gif)

*Los aviones vienen por detrás y de frente; los lanzadores se abren en el suelo.*

Q sube y A baja. El fuego 1 suelta una bomba y el fuego 2 dispara hacia delante; si a la vez se avanza, hacia abajo. Al final de cada fase hay que **posarse en la pista**: cuanto más en el centro, más puntos, hasta 50.000.

![aterrizar](../imagenes/fase2_aterriza.gif)

*Un aterrizaje perfecto.*

**La gasolina es un reloj disfrazado.** El marcador baja siempre igual, 11 por vuelta, y nadie lo mira: lo que deja al helicóptero sin gasolina es pasarse la pista (0xA57F de `programa_a.asm`). Está calculado para llegar a cero justo entonces.

![sin gasolina](../imagenes/sin_gasolina.gif)

## A pie

![la selva](../imagenes/ojos_y_granada.gif)

![lanzar una granada](../imagenes/lanza_granada.gif)

![un soldado abatido](../imagenes/soldado_abatido.gif)

Q salta, sube escalas y entra por las puertas; A se agacha y baja. El fuego 2 dispara y el fuego 1 lanza una granada.

![una puerta](../imagenes/puerta_fase7.gif)

![una escala](../imagenes/escala.gif)

*Las puertas se abren solas al cabo de un rato, pero **no si estás tocándolas** (0x9A76 de `programa_b.asm`): hay que esperar al lado.*

![se ahoga](../imagenes/se_ahoga.gif)

*En la selva, donde no hay una hoja debajo, el soldado se hunde.*

## Los puntos y las vidas

| | |
|---|---|
| Helicóptero | 250 |
| Camión | 500 |
| Avión, según por dónde venga | 750, 1.000 o 1.250 |
| Lanzador, submarino o torre | 1.500 |
| Soldado | 250 |
| Pájaro | 550 **por cada bala**: no se muere |
| Aterrizar | hasta 50.000 |

En la primera parte hay cinco vidas y una más cada 25.000 puntos, sin pasar de seis. En la segunda, nueve, y no se ganan más.

![una vida extra](../imagenes/fase2_vida_extra.gif)

![el pájaro](../imagenes/pajaro_fase5.gif)

*La vida extra, y el pájaro que nunca se muere.*

![se acaban las vidas](../imagenes/sin_vidas_1.gif)

![se acaban en la segunda parte](../imagenes/sin_vidas_2.gif)

*Se acaban las vidas, en la primera parte y en la segunda.*

![el final](../imagenes/final.gif)

*El final: CONTINUARA EN NAVY MOVES.*
