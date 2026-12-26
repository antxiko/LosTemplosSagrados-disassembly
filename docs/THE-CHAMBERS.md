# The Chambers

The central puzzle of part one: ten rooms in a square around another one, separated by walls that open and close when you push stone blocks. All of it comes from a table of 67 bytes (`src/aventura_a.asm`).

## The blocks

You type EMPUJAR (push) and the side: **EMPUJAR NORTE IZQUIERDA**, push north left. Each block opens or closes the wall between two rooms, which are hardly ever yours. The numbers are those of [the map](PART-ONE.html).

| Chamber | Open a way | Close a way |
|---|---|---|
| 24 | north left: 24-25<br>north right: 25-26 | west left: 25-26<br>west right: 24-25 |
| 25 | north: 24-25 | east: 24-25<br>west: 25-26 |
| 26 | north left: 28-29<br>north right: 27-28<br>east right: 26-27 | north centre: 26-27<br>east left: 28-29<br>east centre: 27-28 |
| 27 | east: 26-27 | north: 26-27<br>south: 27-28 |
| 28 | east: 27-28 | north: 28-29<br>south: 27-28 |
| 29 | south right: 29-30<br>east left: 30-31 | south left: 30-31<br>east right: 29-30 |
| 30 | south: 29-30 | east: 29-30<br>west: 30-31 |
| 31 | west left: 31-32<br>west right: 32-33 | south left: 31-32<br>south right: 32-33 |
| 32 | south: 31-32 | north: 32-33<br>west: 31-32 |
| 33 | south: 33-34<br>west: 32-33 | north: 32-33 |

We have checked it by pushing them all in the game. You only need to push the ones that open, and leave the rest alone:

| In | EMPUJAR |
|---|---|
| 24 | NORTE IZQUIERDA (north left). NORTE DERECHA (north right) |
| 26 | NORTE IZQUIERDA. NORTE DERECHA. ESTE DERECHA (east right) |
| 29 | SUR DERECHA (south right). ESTE IZQUIERDA (east left) |
| 31 | OESTE IZQUIERDA (west left). OESTE DERECHA (west right) |
| 33 | SUR (south) |

The one in the central room is not for pushing: the necklace goes on top of it. By hand you get "wrong pressure!", and the walls crush you.

## The tablets

Each one bears a sign of the Mayan calendar. Drop it in its room and it turns into a jade bead.

| Tablet | It is in | Drop it in |
|---|---|---|
| Ik | 29 | 33 |
| Akbal | 30 | 26 |
| Kan | 32 | 29 |
| Chicchan | 25 | 27 |
| Cimi | 27, under the loose slab | 30 |
| Manik | 28 | 31 |
| Lamat | 33 | 25 |
| Muluc | 25 to 31, EXAMINAR SELVA (examine jungle); not in 27 or 28 | 32 |

It is best to carry the Imix bead already: the others join it, and take up a single slot. You step on the loose slab of room 27 by chance, so you have to wait there (ESPERAR); then MOVER LOSA, move the slab.

**Do not wear the necklace**: it "rises up hanging from your neck", with you in it.
