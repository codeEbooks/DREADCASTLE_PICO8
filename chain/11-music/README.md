# Step 11 - music

Dreadcastle for PICO-8 0.2.7: step 11 of 13 of the chain of the book.

## What you see

To be heard: the theme of the game, from the beginning of each level,
and Tom's theme in the arena.

## What is new

- the sounds and the music patterns in the cartridge
- the sound tab: `start_music`

## The buttons

- Left and right: Oscar walks. O (the Z key): he jumps; held longer, he
  jumps higher.
- Up and X: Oscar becomes a bat. O: a beat of the wings. Down: the bat
  dives. Down and X: Oscar again.
- X: a blow of the staff, once Oscar has it.

## The program

| Tab | Lines | New functions |
|---|---|---|
| data | 418 |  |
| main | 140 |  |
| level | 252 |  |
| objects | 182 |  |
| enemies | 262 |  |
| staff | 78 |  |
| tom | 315 |  |
| oscar | 333 |  |
| bat | 193 |  |
| hud | 86 |  |
| sound | 10 | `start_music` |

Tokens: 4895 of 8192.

## Lines that are not in the finished game

A later step replaces them:

- main: `new_game()`
- main: `draw_oscar()`
- objects: `enter(level%levels+1)`
- objects: `enter(level)`
- tom: `new_game()`

## Run it

In PICO-8, from this folder: `load dreadcastle_11.p8`, then `run`.
