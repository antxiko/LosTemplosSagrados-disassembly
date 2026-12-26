# Las Estancias

La prueba central de la primera parte: diez salas en cuadro alrededor de otra, separadas por muros que se abren y se cierran empujando bloques de piedra. Toda ella sale de una tabla de 67 bytes (`src/aventura_a.asm`).

## Los bloques

Se escribe EMPUJAR y el lado: **EMPUJAR NORTE IZQUIERDA**. Cada bloque abre o cierra el muro que hay entre dos salas, que casi nunca son las tuyas. Los números son los del [mapa](PRIMERA-PARTE.html).

| Estancia | Abren un paso | Cierran un paso |
|---|---|---|
| 24 | norte izquierda: 24-25<br>norte derecha: 25-26 | oeste izquierda: 25-26<br>oeste derecha: 24-25 |
| 25 | norte: 24-25 | este: 24-25<br>oeste: 25-26 |
| 26 | norte izquierda: 28-29<br>norte derecha: 27-28<br>este derecha: 26-27 | norte centro: 26-27<br>este izquierda: 28-29<br>este centro: 27-28 |
| 27 | este: 26-27 | norte: 26-27<br>sur: 27-28 |
| 28 | este: 27-28 | norte: 28-29<br>sur: 27-28 |
| 29 | sur derecha: 29-30<br>este izquierda: 30-31 | sur izquierda: 30-31<br>este derecha: 29-30 |
| 30 | sur: 29-30 | este: 29-30<br>oeste: 30-31 |
| 31 | oeste izquierda: 31-32<br>oeste derecha: 32-33 | sur izquierda: 31-32<br>sur derecha: 32-33 |
| 32 | sur: 31-32 | norte: 32-33<br>oeste: 31-32 |
| 33 | sur: 33-34<br>oeste: 32-33 | norte: 32-33 |

Lo hemos comprobado empujándolos todos en el juego. Basta con empujar los que abren y no tocar los demás:

| En | EMPUJAR |
|---|---|
| 24 | NORTE IZQUIERDA. NORTE DERECHA |
| 26 | NORTE IZQUIERDA. NORTE DERECHA. ESTE DERECHA |
| 29 | SUR DERECHA. ESTE IZQUIERDA |
| 31 | OESTE IZQUIERDA. OESTE DERECHA |
| 33 | SUR |

El de la sala central no se empuja: se le pone encima el collar. Con la mano, "¡Presión incorrecta!", y los muros te aplastan.

## Las tabletas

Cada una lleva un signo del calendario maya. Al dejarla en su sala se convierte en una cuenta de jade.

| Tableta | Está en | Se deja en |
|---|---|---|
| Ik | 29 | 33 |
| Akbal | 30 | 26 |
| Kan | 32 | 29 |
| Chicchan | 25 | 27 |
| Cimi | 27, bajo la losa suelta | 30 |
| Manik | 28 | 31 |
| Lamat | 33 | 25 |
| Muluc | 25 a 31, EXAMINAR SELVA; no en la 27 ni en la 28 | 32 |

Conviene llevar ya la cuenta del Imix: las demás se le van uniendo y ocupan un solo hueco. La losa suelta de la 27 se pisa por azar, así que toca ESPERAR; luego, MOVER LOSA.

**No te pongas el collar**: "se eleva colgandote del cuello", contigo dentro.
