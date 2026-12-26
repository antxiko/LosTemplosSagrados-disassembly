# La cinta rota

**Hay una cinta de Los Templos Sagrados para MSX con la segunda parte ilegible.** Es la que hemos desensamblado. Carga bien, y esto es lo que sale:

![el título con la cinta original](../imagenes/rota_titulo.png)

Tendría que ser esto:

![el título de verdad](../imagenes/titulo_b.png)

Y ya dentro del juego, con la clave escrita a ciegas:

![el juego con la cinta original](../imagenes/rota_juego.png)

![el juego de verdad](../imagenes/buena_juego.png)

## Por qué

Cada cara tiene su cargador, que lee cuatro bloques y los pone en su sitio: la pantalla, la base de datos, los dibujos con la letra, y el programa. El de los dibujos cambia de tamaño en cada parte, y tiene que acabar siempre en 0xAFFF. Así que empieza en un sitio distinto:

| | Primera parte | Segunda parte |
|---|---|---|
| cuánto ocupan los dibujos | 14.380 bytes | 11.460 bytes |
| dónde tienen que ir | 0x77D4 | **0x833C** |
| dónde los pone el cargador | 0x77D4 | **0x77D4** |

Quien preparó la segunda cara cambió los tamaños y **se olvidó de cambiar la dirección**. Los dibujos y la letra acaban 2.920 bytes más abajo de donde los busca el programa, que escribe con lo que encuentra allí.

Está en la instrucción de 0xD538 de `cargador_b.asm`: dice `ld ix,077d4h`, y tendría que decir `ld ix,0833ch`.

## Cómo arreglarlo

Son dos bytes del cargador, en 0xD53A: **3C 83** en vez de D4 77. Hay que cambiarlos antes de que lea la cinta, así que en un emulador es más cómodo usar una cinta ya corregida. Circula una hecha a partir de esta; hemos mirado qué cambia, y son esos dos bytes.

Aquí las pantallas y la solución de la segunda parte están hechas con los dibujos puestos en 0x833C, en la memoria. La cinta no se ha tocado.

## Se dieron cuenta

La reedición del *Pack Dinamic 92* trae los mismos cuatro bloques, y su cargador **ya dice 0x833C**. También una copia en .cas que hemos mirado.

El fallo de esta cinta no parece de la copia: los dos bytes que están mal son justo los de la primera parte, y los cuatro bloques cuadran con su suma de comprobación. No lo hemos probado en un MSX de verdad.
