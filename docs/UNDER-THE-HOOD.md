# Under the hood

## Rebuilding the tapes

The tapes are not distributed. With yours in the root as `templos_a.tsx` (54,827 bytes, sha1 `f3516f843f34723c798b80b1aa2c8de0fa07d0cd`) and `templos_b.tsx` (51,583 bytes, sha1 `53d0d8858ed8069c02b74bc20c7c3ec4b9d252f2`):

    make              # trace, listings, the tapes assembled byte for byte, and checks
    make test         # the tests of the listing
    make test_juego   # the tests of the game, with both solutions (they need gcc and an MSX BIOS)
    make imagenes     # the screens (needs PIL)
    make gif          # the scenes
    make web          # the pages, with Jekyll

`make verify` reassembles the nine listings, builds both sides from them and compares them in full with the originals.

## The figures

| | |
|---|---|
| bytes in the nine listings | 88,185 |
| of which, code | 8,956 |
| and data | 79,229 |
| instructions | 4,633 |
| commented instructions | 1,833 (39.6%) |
| routines and labels | 695 |

Ten stray bytes are left in the pictures that nobody has been seen to use. It has not been tested on a real MSX. The comments in the listings are in Spanish.

## The listings

| | What it is |
|---|---|
| `cargador_a.asm`, `cargador_b.asm` | the fast loader of each side; the second one, [with the wrong address](THE-BROKEN-TAPE.html) |
| `ranuras.asm` | finds where the RAM is |
| `interprete.asm` | the program: the DAAD interpreter, the same on both sides |
| `portada.asm` | the loading screen |
| `aventura_a.asm`, `aventura_b.asm` | each part: vocabulary, texts, connections, objects and orders, **with everything written alongside** |
| `dibujos_a.asm`, `dibujos_b.asm` | the pictures, order by order |

| In `interprete.asm` | |
|---|---|
| `proceso_0` (0xB12D) | running process 0, which is the whole game |
| `fila_siguiente` (0xB140) | the next row of a process |
| `orden_siguiente` (0xB17C) | running an order |
| `o_extern` (0xB2BA) | calling the routine the database brings along |
| `peso_de_objeto` (0xB8CF) | what an object weighs, with its contents |
| `uno_de_la_lista` (0xBA6B) | listing objects |
| `busca_palabra` (0xBC88) | looking up a word |
| `pide_linea` (0xC025) | asking for a line |
| `pinta_dibujo` (0xC2B8) | painting a picture |
| `recorre_dibujo` (0xC31E) | going through its orders |
| `lee_tecla` (0xC880) | waiting for a key |
| `pon_ventana` (0xC8D8) | changing window |
| `escribe_letra` (0xC99A) | writing a letter |
| `interrupcion` (0xCF9A) | the interrupt |
| `arranca` (0xCFCF) | the start-up |

## How it is made

- **The tape is in Spectrum format.** BASIC only loads a small program; the rest are four blocks with the format and speed of that computer, and `cargador_a.asm` has a routine that reads them just like its ROM did. Coloured stripes on the border included (0xD626).
- **The loading screen is the Spectrum's too**: it is copied to 0x4000, where it lived there, and from that place it goes to the MSX cell by cell (0xD641).
- **The program knows nothing about temples.** It is DAAD, the system Aventuras AD used to make its games for several computers. It reads a database and obeys it: 577 rules in part one and 589 in part two.
- **This version accepts routines from outside.** Part one brings one, twelve bytes long: it copies the table of [the Chambers](THE-CHAMBERS.html) into memory.
- **It sets up its own interrupts**: 257 equal bytes, so that wherever it lands it always jumps to its own (0xCFDA).
- **The texts are compressed**, with their bits inverted: nothing on the tape can be read.
- **The pictures are instructions**, not images: point, line, fill, colour, and calling another picture. There are 60 in part one and 57 in part two; many are pieces used again and again.

![a screen being drawn](imagenes/se_dibuja.gif)

- **There is no sound.**
