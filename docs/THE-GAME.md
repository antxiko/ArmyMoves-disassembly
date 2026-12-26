# The game

![the loading screen](imagenes/portada.png)

*The loading screen (0xB3B0 in `pantalla.asm`). It is signed J. Cubedo.*

A mission in seven phases, shared out between **the two sides of the tape**. In the first you drive: a jeep along a bridge full of gaps and a helicopter over the desert, the sea and the jungle. On finishing it, the game gives you a number. The second side asks for that number before letting you play the rest, on foot: the jungle, the barracks and, inside, the safe.

![the menu](imagenes/menu_1.gif)

*The menu, with the enemies strolling through it.*

## The keys

| | Keyboard | Joystick |
|---|---|---|
| Moving | Q, A, O and P (up, down, left and right) | stick |
| Fire 1 | CAPS | space |
| Fire 2 | space | button |
| Restart | 9 | 9 |
| Pause | 0 | 0 |

Option 1 of the menu, besides choosing the keyboard, **asks for the eight keys one by one**. M turns the music off and on, during the game too.

![choosing the keys](imagenes/define_teclas.gif)

## The jeep

![a truck](imagenes/fase1_camion.gif)

![a helicopter](imagenes/fase1_helicoptero.gif)

Q jumps the gaps. Fire 2 shoots upwards, at the helicopters; fire 1, forwards, at the trucks, which jump as well.

![the jeep sinks](imagenes/fase1_se_hunde.gif)

*Falling through a gap.*

## The helicopter

![planes](imagenes/fase2_aviones.gif)

![a plane head-on](imagenes/fase2_avion_de_frente.gif)

![a launcher](imagenes/fase2_silo.gif)

*The planes come from behind and head-on; the launchers open in the ground.*

Q goes up and A goes down. Fire 1 drops a bomb and fire 2 shoots forwards; if you are advancing at the same time, downwards. At the end of each phase you have to **land on the pad**: the nearer the centre, the more points, up to 50,000.

![landing](imagenes/fase2_aterriza.gif)

*A perfect landing.*

**The fuel is a clock in disguise.** The gauge always falls at the same rate, 11 per pass, and nobody looks at it: what leaves the helicopter without fuel is flying past the pad (0xA57F in `programa_a.asm`). It is worked out to reach zero exactly then.

![out of fuel](imagenes/sin_gasolina.gif)

## On foot

![the jungle](imagenes/ojos_y_granada.gif)

![throwing a grenade](imagenes/lanza_granada.gif)

![a soldier shot](imagenes/soldado_abatido.gif)

Q jumps, climbs ladders and goes through doors; A crouches and climbs down. Fire 2 shoots and fire 1 throws a grenade.

![a door](imagenes/puerta_fase7.gif)

![a ladder](imagenes/escala.gif)

*The doors open by themselves after a while, but **not if you are touching them** (0x9A76 in `programa_b.asm`): you have to wait beside them.*

![he sinks](imagenes/se_ahoga.gif)

*In the jungle, where there is no leaf underfoot, the soldier sinks.*

## Score and lives

| | |
|---|---|
| Helicopter | 250 |
| Truck | 500 |
| Plane, depending on where it comes from | 750, 1,000 or 1,250 |
| Launcher, submarine or tower | 1,500 |
| Soldier | 250 |
| Bird | 550 **for each bullet**: it does not die |
| Landing | up to 50,000 |

The first part gives five lives and one more every 25,000 points, up to six. The second, nine, and no more can be won.

![an extra life](imagenes/fase2_vida_extra.gif)

![the bird](imagenes/pajaro_fase5.gif)

*The extra life, and the bird that never dies.*

![out of lives](imagenes/sin_vidas_1.gif)

![out of lives in the second part](imagenes/sin_vidas_2.gif)

*Out of lives, in the first part and in the second.*

![the ending](imagenes/final.gif)

*The ending: CONTINUARA EN NAVY MOVES, "to be continued in Navy Moves".*
