#!/usr/bin/env python3
"""EL CONTENIDO de la web de este juego: lo unico que es de este juego. Las cifras las comprueba tests/test_web.py."""

NOMBRE = 'Army Moves'
EDITOR = 'Dinamic'
ANIO = 1987
REPOSITORIO = 'https://github.com/antxiko/ArmyMoves-disassembly'
SHA1 = 'f0a89e47696f225728f66d143124b4164ea94e5a'
TAM = 88659
CODIGO = 28515
DATOS = 60144
RUTINAS = 1580
INSTRUCCIONES = 13740
COMENTARIOS = 7083


def densidad(idioma):
    """El porcentaje comentado, con la coma o el punto de cada idioma."""
    d = "%.1f" % (100.0 * COMENTARIOS / INSTRUCCIONES)
    return d.replace(".", ",") if idioma == "es" else d


PIE_LEGAL = {'es': '<em>Army Moves</em> es un juego de Dinamic de 1987 para MSX. Todos los derechos sobre el juego siguen siendo de sus '
       'titulares. Este trabajo es de preservaci&oacute;n, estudio y documentaci&oacute;n, y la imagen del original no se '
       'distribuye.',
 'en': '<em>Army Moves</em> is a 1987 Dinamic game for the MSX. All rights in the game remain with their holders. This is '
       'preservation, study and documentation work, and the image of the original is not distributed.'}

PORTADA = {'es': {'titulo': 'Army Moves - desensamblado comentado',
        'claim': 'Un jeep, un helic&oacute;ptero y un soldado en siete fases. Aqu&iacute; est&aacute;n los mapas, todos los '
                 'dibujos y <b>las dos partes jugadas de principio a fin</b>. Y sus secretos: la clave de la segunda parte es '
                 '37215, <b>pero valen otras cuatro</b>, la gasolina es un reloj disfrazado y <b>el juego est&aacute; escrito en '
                 'BASIC</b>.',
        'ficha': ['Dinamic Soft. - <b>(c) 1987</b>',
                  'programa de <b>V&iacute;ctor Ruiz</b>',
                  'pantalla de carga de <b>J. Cubedo</b>',
                  'cinta de <b>dos caras</b>, 50.011 bytes cada una',
                  '<b>MSX</b>, 64 KB',
                  'Volcado <b>f0a89e47...</b>'],
        'aviso': '<b>Aqu&iacute; no hay capturas de otro emulador.</b> Cada imagen sale de <b>los datos de la cinta</b> o de '
                 '<b>ejecutarla</b> en un emulador nuestro, y las partidas est&aacute;n jugadas con las teclas.'},
 'en': {'titulo': 'Army Moves - commented disassembly',
        'claim': 'A jeep, a helicopter and a soldier in seven phases. Here are the maps, all the drawings and <b>both parts '
                 'played from beginning to end</b>. And its secrets: the code for the second part is 37215, <b>but four others '
                 'work</b>, the fuel is a clock in disguise and <b>the game is written in BASIC</b>.',
        'ficha': ['Dinamic Soft. - <b>(c) 1987</b>',
                  'program by <b>V&iacute;ctor Ruiz</b>',
                  'loading screen by <b>J. Cubedo</b>',
                  '<b>two-sided</b> tape, 50,011 bytes each',
                  '<b>MSX</b>, 64 KB',
                  'Dump <b>f0a89e47...</b>'],
        'aviso': "<b>There are no screenshots from another emulator here.</b> Every picture comes from <b>the tape's own "
                 'data</b> or from <b>running it</b> on an emulator of ours, and the games are played with the keys.'}}

PAGINAS = [[('THE-GAME.html',
   'EL-JUEGO.html',
   'The game',
   'El juego',
   'the keys, the jeep, the helicopter, the soldier and the score',
   'las teclas, el jeep, el helic&oacute;ptero, el soldado y los puntos'),
  ('THE-PHASES.html',
   'LAS-FASES.html',
   'The phases',
   'Las fases',
   'the seven maps, and each phase played in full',
   'los siete mapas, y cada fase jugada entera'),
  ('THE-PICTURES.html',
   'LOS-DIBUJOS.html',
   'The pictures',
   'Los dibujos',
   'everything that moves, and the pieces of the rooms',
   'todo lo que se mueve, y las piezas de las salas'),
  ('THE-SOUND.html',
   'EL-SONIDO.html',
   'The sound',
   'El sonido',
   'two songs and fourteen effects, in MP3',
   'dos canciones y catorce efectos, en MP3'),
  ('THE-TEXTS.html',
   'LOS-TEXTOS.html',
   'The texts',
   'Los textos',
   'everything it writes, translated, and who signs it',
   'todo lo que escribe, traducido, y qui&eacute;n lo firma')],
 [('SECRETS-AND-BUGS.html',
   'SECRETOS-Y-FALLOS.html',
   'Secrets and bugs',
   'Secretos y fallos',
   'five codes instead of one, the compiled BASIC and the bird that cannot be killed',
   'cinco claves en vez de una, el BASIC compilado y el p&aacute;jaro que no se muere')],
 [('UNDER-THE-HOOD.html',
   'POR-DENTRO.html',
   'Under the hood',
   'Por dentro',
   'the two sides, the engine and the maps',
   'las dos caras, el motor y los mapas')]]

VIEJAS = {}

LOGOTIPO = 'portada.png'
