# Under the hood

## The figures

| | |
|---|---|
| The dump | 128 KB, sha1 `2588b9ade775b93f03fd4b17fd3f78ba70b556d6` |
| Code | 30,880 bytes |
| Named data | 100,192 bytes |
| Instructions | 14,664 |
| Commented | 6,425, 43.8% |
| Written by hand | 962; 230 come from the notes on the first game |
| Routines and labels | 1,720 |

The rest of the comments come from a program: which variable is read, which routine is called or what the text says.

## Two games in the same place

It is a 128 KB MegaROM that switches banks 16 KB at a time. **The town and the labyrinth are two 32 KB programs living at the same addresses**, and they are never there together.

| Bank | |
|---|---|
| 0 and 1 | The town |
| 2 and 3 | The labyrinth |
| 4 | The creatures' drawings |
| 5, 6 and 7 | The three voices |

To enter the Temple, `salta_al_laberinto` (0xA1DC) changes the bank under its own feet and jumps. Whatever the two share, such as drawing the corridor or fighting, **is there twice**.

The town is almost that of the first game: five out of six instructions match.

## One square, one byte

Each floor is 256 bytes of walls and another 256 of events. In the events, half a byte says what you meet and the other half the trap or the stairs. But **if the square has a secret wall, the same byte is something else**: the X and Y where you come out on crossing it. That is how the squares you cannot step on are made.

## How much damage a spell does

`cuanto_dano` (0x62D1): your magic times twenty, divided by the spell's number, sixty at most, and then times the number and divided by ten. So the high spells are only worth it with a lot of magic. Half of the other one's magic protects it.

## Putting it back together

The ROM is not distributed. Put yours in the root as `blackonyx2.rom` and run `make`: it assembles the six listings and checks that **the same one comes out, byte for byte**.
