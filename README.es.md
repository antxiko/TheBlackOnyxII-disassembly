# The Black Onyx II - desensamblado comentado

*(Also [in English](README.md).)*

El desensamblado comentado de **The Black Onyx II** (ASCII, 1986) para MSX, un cartucho de 128 KB.

- **100 %** del binario explicado: 30.880 bytes de código y 100.192 de datos con nombre; ni un byte sin asignar.
- **43,8 %** de las instrucciones comentadas, 1.720 rutinas y etiquetas.
- El listado reensambla en el volcado **byte a byte** (`make verify`).
- Los ocho pisos: [EL MAPA](docs/es/EL-MAPA.md).
- El final, y por qué hay que salir del cuerpo: [CÓMO SE ACABA](docs/es/COMO-SE-ACABA.md).
- Cada imagen y cada sonido sale de leer la ROM o de ejecutarla en un MSX emulado por nosotros.

La web: <https://antxiko.github.io/TheBlackOnyxII-disassembly/es/>
(en inglés: <https://antxiko.github.io/TheBlackOnyxII-disassembly/>).

## Rehacerlo

La imagen del original no se distribuye. Pon la tuya en la raíz como `blackonyx2.rom` (sha1 `2588b9ad...`) y ejecuta `make`. Los detalles están en [POR DENTRO](docs/es/POR-DENTRO.md).

## Legal

El juego es de sus titulares. La licencia de `LICENSE` cubre solo las herramientas, los comentarios, el análisis y la documentación. Lee [AVISO-LEGAL.md](AVISO-LEGAL.md).
