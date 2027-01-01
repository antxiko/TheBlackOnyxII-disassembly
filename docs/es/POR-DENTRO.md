# Por dentro

## Las cifras

| | |
|---|---|
| El volcado | 128 KB, sha1 `2588b9ade775b93f03fd4b17fd3f78ba70b556d6` |
| Código | 30.880 bytes |
| Datos con nombre | 100.192 bytes |
| Instrucciones | 14.664 |
| Comentadas | 6.425, el 43,8 % |
| Escritas a mano | 962; 230 vienen de las notas del primer juego |
| Rutinas y etiquetas | 1.720 |

El resto de los comentarios los pone un programa: qué variable se lee, qué rutina se llama o qué dice el texto.

## Dos juegos en el mismo sitio

Es un MegaROM de 128 KB que cambia de banco de 16 en 16 KB. **La ciudad y el laberinto son dos programas de 32 KB que ocupan las mismas direcciones**, y nunca están a la vez.

| Banco | |
|---|---|
| 0 y 1 | La ciudad |
| 2 y 3 | El laberinto |
| 4 | Los dibujos de los bichos |
| 5, 6 y 7 | Las tres voces |

Para entrar en el templo, `salta_al_laberinto` (0xA1DC) cambia el banco bajo sus propios pies y salta. Lo que los dos comparten, como dibujar el pasillo o pelear, **está dos veces**.

La ciudad es casi la del primer juego: cinco de cada seis instrucciones casan con las suyas.

## Una casilla, un byte

Cada piso son 256 bytes de muros y otros 256 de sucesos. En el de sucesos, medio byte dice lo que te encuentras y el otro medio la trampa o la escalera. Pero **si la casilla tiene un muro secreto, el mismo byte es otra cosa**: la X y la Y adonde sales al cruzarlo. Con eso se hacen los sitios que no se pueden pisar.

## Cuánto daño hace un hechizo

`cuanto_dano` (0x62D1): tu magia por veinte, entre el número del hechizo, sesenta como mucho, y otra vez por el número y entre diez. Así, los hechizos altos solo valen la pena con mucha magia. Al otro lo protege la mitad de la suya.

## Volver a montarlo

La ROM no se distribuye. Pon la tuya en la raíz como `blackonyx2.rom` y ejecuta `make`: ensambla los seis listados y comprueba que sale **la misma, byte a byte**.
