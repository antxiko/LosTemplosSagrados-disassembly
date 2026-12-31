#!/usr/bin/env python3
"""EL CONTENIDO de la web de este juego: lo unico que es de este juego. Las cifras las comprueba tests/test_web.py."""

NOMBRE = 'Los Templos Sagrados'
EDITOR = 'Dinamic'
ANIO = 1991
REPOSITORIO = 'https://github.com/antxiko/LosTemplosSagrados-disassembly'
SHA1 = 'f3516f843f34723c798b80b1aa2c8de0fa07d0cd'
TAM = 88185
CODIGO = 8956
DATOS = 79229
RUTINAS = 695
INSTRUCCIONES = 4633
COMENTARIOS = 1833


def densidad(idioma):
    """El porcentaje comentado, con la coma o el punto de cada idioma."""
    d = "%.1f" % (100.0 * COMENTARIOS / INSTRUCCIONES)
    return d.replace(".", ",") if idioma == "es" else d


PIE_LEGAL = {'es': '<em>Los Templos Sagrados</em> es un juego de Aventuras AD y Dinamic de 1991 para MSX. Todos los derechos sobre el juego '
       'siguen siendo de sus titulares. Este trabajo es de preservaci&oacute;n, estudio y documentaci&oacute;n, y la imagen del '
       'original no se distribuye.',
 'en': '<em>Los Templos Sagrados</em> is a 1991 Aventuras AD / Dinamic game for the MSX. All rights in the game remain with '
       'their holders. This is preservation, study and documentation work, and the image of the original is not distributed.'}

PORTADA = {'es': {'titulo': 'Los Templos Sagrados - desensamblado comentado',
        'claim': 'Muros que se mueven, un collar de cuentas mayas y una mujer bajo una ceiba. Aqu&iacute; est&aacute; <b>el mapa '
                 'de las dos partes para moverse por &eacute;l</b>, con sus 54 pantallas y sus textos, <b>la soluci&oacute;n '
                 'entera</b> y qu&eacute; hace cada bloque de las Estancias. Y un hallazgo: <b>en la segunda cinta no se '
                 'le&iacute;a nada</b>, por una direcci&oacute;n equivocada en el cargador.',
        'ficha': ['Aventuras AD / Dinamic - <b>1991</b>',
                  'direcci&oacute;n de <b>Andr&eacute;s Samudio</b>',
                  'programa de <b>Juan Manuel Medina</b> y <b>Juan Luis Cervera</b>',
                  'gr&aacute;ficos de <b>Paco Zarco</b>, <b>Carlos Marqu&eacute;s</b> y <b>Jos&eacute; Luis Masmano</b>',
                  'cinta de <b>dos caras</b>',
                  '<b>MSX</b>, 64 KB',
                  '<b>2 partes</b>, con clave',
                  'Volcado <b>f3516f84...</b>'],
        'aviso': '<b>Aqu&iacute; no hay capturas de otro emulador.</b> Cada pantalla la dibuja <b>el propio juego</b>, ejecutado '
                 'en un emulador nuestro, llev&aacute;ndolo a cada localidad.'},
 'en': {'titulo': 'Los Templos Sagrados - commented disassembly',
        'claim': 'Walls that move, a necklace of Mayan beads and a woman under a ceiba tree. Here is <b>a map of both parts to '
                 'move around</b>, with its 54 screens and their texts translated, <b>the whole solution</b> and what every '
                 'block of the Chambers does. And a discovery: <b>on the second tape nothing could be read</b>, because of a '
                 'wrong address in the loader.',
        'ficha': ['Aventuras AD / Dinamic - <b>1991</b>',
                  'directed by <b>Andr&eacute;s Samudio</b>',
                  'program by <b>Juan Manuel Medina</b> and <b>Juan Luis Cervera</b>',
                  'graphics by <b>Paco Zarco</b>, <b>Carlos Marqu&eacute;s</b> and <b>Jos&eacute; Luis Masmano</b>',
                  '<b>two-sided</b> tape',
                  '<b>MSX</b>, 64 KB',
                  '<b>2 parts</b>, with a password',
                  'Dump <b>f3516f84...</b>'],
        'aviso': '<b>There are no screenshots from another emulator here.</b> Every screen is drawn by <b>the game itself</b>, '
                 'run on an emulator of ours and taken to each place.'}}

PAGINAS = [[('THE-GAME.html',
   'EL-JUEGO.html',
   'The game',
   'El juego',
   'how to talk to it, and what you can carry',
   'c&oacute;mo se le habla, y lo que se puede llevar'),
  ('PART-ONE.html',
   'PRIMERA-PARTE.html',
   'Part one',
   'Primera parte',
   'the map to move around, with all its screens',
   'el mapa para moverse, con todas sus pantallas'),
  ('PART-TWO.html',
   'SEGUNDA-PARTE.html',
   'Part two',
   'Segunda parte',
   'the map to move around, with all its screens',
   'el mapa para moverse, con todas sus pantallas'),
  ('THE-SOLUTION.html',
   'LA-SOLUCION.html',
   'The solution',
   'La soluci&oacute;n',
   'both parts, step by step',
   'las dos partes, paso a paso'),
  ('THE-CHAMBERS.html',
   'LAS-ESTANCIAS.html',
   'The Chambers',
   'Las Estancias',
   'what each block and each tablet does',
   'qu&eacute; hace cada bloque y cada tableta')],
 [('THE-BROKEN-TAPE.html',
   'LA-CINTA-ROTA.html',
   'The broken tape',
   'La cinta rota',
   'the wrong address that left part two unreadable',
   'la direcci&oacute;n que dej&oacute; ilegible la segunda parte'),
  ('SECRETS-AND-BUGS.html',
   'SECRETOS-Y-FALLOS.html',
   'Secrets and bugs',
   'Secretos y fallos',
   'the golden trap, the sleeping sheep and the bored parrot',
   'la trampa de oro, la oveja dormida y el loro')],
 [('UNDER-THE-HOOD.html',
   'POR-DENTRO.html',
   'Under the hood',
   'Por dentro',
   "the Spectrum's tape format on an MSX, and DAAD",
   'el formato de cinta del Spectrum en un MSX, y DAAD')]]

VIEJAS = {}

LOGOTIPO = 'rotulo.png'
