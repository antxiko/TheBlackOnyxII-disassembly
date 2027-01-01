#!/usr/bin/env python3
"""EL CONTENIDO de la web de este juego: lo unico que es de este juego. Las cifras las comprueba tests/test_web.py."""

NOMBRE = 'The Black Onyx II'
EDITOR = 'ASCII'
ANIO = 1986
REPOSITORIO = 'https://github.com/antxiko/TheBlackOnyxII-disassembly'
SHA1 = '2588b9ade775b93f03fd4b17fd3f78ba70b556d6'
TAM = 131072
CODIGO = 30880
DATOS = 100192
RUTINAS = 1720
INSTRUCCIONES = 14664
COMENTARIOS = 6425


def densidad(idioma):
    """El porcentaje comentado, con la coma o el punto de cada idioma."""
    d = "%.1f" % (100.0 * COMENTARIOS / INSTRUCCIONES)
    return d.replace(".", ",") if idioma == "es" else d


PIE_LEGAL = {'es': '<em>The Black Onyx II</em> es un juego de B.P.S. y ASCII de 1986 para MSX. Todos los derechos sobre el juego siguen '
       'siendo de sus titulares. Este trabajo es de preservaci&oacute;n, estudio y documentaci&oacute;n, y la imagen del '
       'original no se distribuye.',
 'en': '<em>The Black Onyx II</em> is a 1986 B.P.S. and ASCII game for the MSX. All rights in the game remain with their '
       'holders. This is preservation, study and documentation work, and the image of the original is not distributed.'}

PORTADA = {'es': {'titulo': 'The Black Onyx II - desensamblado comentado',
        'claim': 'En busca del Cristal de Fuego. Aqu&iacute; est&aacute;n <b>los ocho pisos</b>, los veintiocho hechizos, los '
                 'cuarenta bichos, <b>las tres frases que dice el cartucho</b> y <b>la casilla en la que solo se entra con el '
                 'alma</b>.',
        'ficha': ['<b>ASCII, 1986</b>',
                  '<b>De B.P.S.</b>',
                  'ocho pisos',
                  '<b>128 KB</b>',
                  '<b>MSX</b>',
                  'Volcado <b>2588b9ad...</b>'],
        'aviso': '<b>Aqu&iacute; no hay capturas de otro emulador.</b> Cada imagen sale de <b>leer la ROM</b> o de '
                 '<b>ejecutarla</b> en un emulador nuestro.'},
 'en': {'titulo': 'The Black Onyx II - commented disassembly',
        'claim': 'Search for the Fire Crystal. Here are <b>the eight floors</b>, the twenty-eight spells, the forty creatures, '
                 '<b>the three phrases the cartridge says</b> and <b>the square you can only enter with your soul</b>.',
        'ficha': ['<b>ASCII, 1986</b>',
                  '<b>By B.P.S.</b>',
                  'eight floors',
                  '<b>128 KB</b>',
                  '<b>MSX</b>',
                  'Dump <b>2588b9ad...</b>'],
        'aviso': '<b>There are no screenshots from another emulator here.</b> Every picture comes from <b>reading the ROM</b> or '
                 '<b>running it</b> on an emulator of ours.'}}

PAGINAS = [[('THE-GAME.html', 'EL-JUEGO.html', 'The game', 'El juego', 'keys, town and fights', 'las teclas, la ciudad y las peleas'),
  ('THE-MAP.html', 'EL-MAPA.html', 'The map', 'El mapa', 'the town and eight floors', 'la ciudad y ocho pisos'),
  ('MAGIC.html', 'LA-MAGIA.html', 'Magic', 'La magia', 'twenty-eight spells', 'veintiocho hechizos'),
  ('THE-CREATURES.html',
   'LOS-BICHOS.html',
   'The creatures',
   'Los bichos',
   'forty, with their numbers',
   'cuarenta, con sus n&uacute;meros'),
  ('THE-SOUND.html', 'EL-SONIDO.html', 'The sound', 'El sonido', 'three recorded voices', 'tres voces grabadas')],
 [('HOW-IT-ENDS.html',
   'COMO-SE-ACABA.html',
   'How it ends',
   'C&oacute;mo se acaba',
   'the colours, the word and the Crystal',
   'los colores, la palabra y el Cristal'),
  ('SECRETS.html', 'SECRETOS.html', 'Secrets', 'Secretos', 'eight digits and a name', 'ocho cifras y un nombre')],
 [('THE-TEXTS.html', 'LOS-TEXTOS.html', 'The texts', 'Los textos', 'from Japanese', 'del japon&eacute;s'),
  ('UNDER-THE-HOOD.html',
   'POR-DENTRO.html',
   'Under the hood',
   'Por dentro',
   'two games in one place',
   'dos juegos en el mismo sitio')]]

VIEJAS = {}

LOGOTIPO = 'rotulo.png'
