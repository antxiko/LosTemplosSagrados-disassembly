# The broken tape

**There is a tape of Los Templos Sagrados for the MSX with an unreadable part two.** It is the one we have disassembled. It loads well, and this is what comes out:

![the title with the original tape](imagenes/rota_titulo.png)

It should be this:

![the real title](imagenes/titulo_b.png)

And inside the game, with the password typed blind:

![the game with the original tape](imagenes/rota_juego.png)

![the real game](imagenes/buena_juego.png)

## Why

Each side has its own loader, which reads four blocks and puts them in place: the screen, the database, the pictures with the letters, and the program. The pictures have a different size in each part, and must always end at 0xAFFF. So they start at a different place:

| | Part one | Part two |
|---|---|---|
| size of the pictures | 14,380 bytes | 11,460 bytes |
| where they must go | 0x77D4 | **0x833C** |
| where the loader puts them | 0x77D4 | **0x77D4** |

Whoever prepared the second side changed the sizes and **forgot to change the address**. Pictures and letters end up 2,920 bytes below where the program looks for them, and it writes with whatever it finds there.

It is in the instruction at 0xD538 of `cargador_b.asm`: it says `ld ix,077d4h`, and it should say `ld ix,0833ch`.

## How to mend it

It takes two bytes of the loader, at 0xD53A: **3C 83** instead of D4 77. They have to be changed before it reads the tape, so on an emulator it is easier to use a tape that has already been corrected. There is one around made from this one; we have looked at what it changes, and it is those two bytes.

Here the screens and the solution of part two were made with the pictures put at 0x833C, in memory. The tape has not been touched.

## They noticed

The reissue in the *Pack Dinamic 92* has the same four blocks, and its loader **does say 0x833C**. So does a .cas copy we have looked at.

The fault on this tape does not look like a bad copy: the two wrong bytes are exactly those of part one, and all four blocks match their checksum. We have not tried it on a real MSX.
