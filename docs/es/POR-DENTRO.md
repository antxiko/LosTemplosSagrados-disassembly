# Por dentro

## Rehacer las cintas

Las cintas no se distribuyen. Con las tuyas en la raíz como `templos_a.tsx` (54.827 bytes, sha1 `f3516f843f34723c798b80b1aa2c8de0fa07d0cd`) y `templos_b.tsx` (51.583 bytes, sha1 `53d0d8858ed8069c02b74bc20c7c3ec4b9d252f2`):

    make              # trazado, listados, las cintas montadas byte a byte y comprobaciones
    make test         # las pruebas del listado
    make test_juego   # las pruebas del juego, con las dos soluciones (necesitan gcc y una BIOS de MSX)
    make imagenes     # las pantallas (necesita PIL)
    make gif          # las escenas
    make web          # las páginas, con Jekyll

`make verify` reensambla los nueve listados, monta con ellos las dos caras y las compara enteras con las originales.

## Las cifras

| | |
|---|---|
| bytes en los nueve listados | 88.185 |
| de ellos, código | 8.956 |
| y datos | 79.229 |
| instrucciones | 4.633 |
| instrucciones comentadas | 1.833 (39,6 %) |
| rutinas y etiquetas | 695 |

Quedan diez bytes sueltos en los dibujos que no se ha visto que use nadie. No se ha probado en un MSX de verdad.

## Los listados

| | Qué es |
|---|---|
| `cargador_a.asm`, `cargador_b.asm` | el cargador rápido de cada cara; el segundo, [con la dirección mal](LA-CINTA-ROTA.html) |
| `ranuras.asm` | busca dónde está la RAM |
| `interprete.asm` | el programa: el intérprete DAAD, igual en las dos caras |
| `portada.asm` | la pantalla de carga |
| `aventura_a.asm`, `aventura_b.asm` | cada parte: vocabulario, textos, conexiones, objetos y órdenes, **con todo escrito al lado** |
| `dibujos_a.asm`, `dibujos_b.asm` | los dibujos, orden a orden |

| En `interprete.asm` | |
|---|---|
| `proceso_0` (0xB12D) | ejecutar el proceso 0, que es el juego entero |
| `fila_siguiente` (0xB140) | la fila siguiente de un proceso |
| `orden_siguiente` (0xB17C) | ejecutar una orden |
| `o_extern` (0xB2BA) | llamar a la rutina que traiga la base de datos |
| `peso_de_objeto` (0xB8CF) | lo que pesa un objeto, con lo de dentro |
| `uno_de_la_lista` (0xBA6B) | listar objetos |
| `busca_palabra` (0xBC88) | buscar una palabra |
| `pide_linea` (0xC025) | pedir una línea |
| `pinta_dibujo` (0xC2B8) | pintar un dibujo |
| `recorre_dibujo` (0xC31E) | recorrer sus órdenes |
| `lee_tecla` (0xC880) | esperar una tecla |
| `pon_ventana` (0xC8D8) | cambiar de ventana |
| `escribe_letra` (0xC99A) | escribir una letra |
| `interrupcion` (0xCF9A) | la interrupción |
| `arranca` (0xCFCF) | el arranque |

## Cómo está hecho

- **La cinta va como en el Spectrum.** El BASIC solo carga un programita; el resto son cuatro bloques con el formato y la velocidad de aquel ordenador, y `cargador_a.asm` lleva una rutina que los lee igual que su ROM. Hasta con las rayas de colores en el borde (0xD626).
- **La pantalla de carga también es la del Spectrum**: se copia a 0x4000, que es donde estaba allí, y de ahí se pasa al MSX casilla a casilla (0xD641).
- **El programa no sabe nada de templos.** Es DAAD, el sistema con que Aventuras AD hacía sus juegos para varios ordenadores. Lee una base de datos y la obedece: 577 reglas en la primera parte y 589 en la segunda.
- **Esta versión admite rutinas de fuera.** La primera parte trae una, de doce bytes: copia a la memoria la tabla de [las Estancias](LAS-ESTANCIAS.html).
- **Pone sus propias interrupciones**: 257 bytes iguales, para que caiga donde caiga salte siempre a la suya (0xCFDA).
- **Los textos van comprimidos**, con los bits al revés: en la cinta no se lee nada.
- **Los dibujos son instrucciones**, no imágenes: punto, línea, rellenar, color, y llamar a otro dibujo. Hay 60 en la primera parte y 57 en la segunda; muchos son trozos que se repiten.

![una pantalla dibujándose](../imagenes/se_dibuja.gif)

- **No hay sonido.**
