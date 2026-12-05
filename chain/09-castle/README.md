# Step 09 - castle

Dreadcastle for PICO-8 0.2.7: step 9 of 13 of the chain of the book.

## What you see

The other four levels: the grey crags, the frozen pass, the gate of
Dreadcastle and the throne tower, with five new enemies. The game is as
long as it will be; after the last gate it begins again.

## What is new

- only data: two more places and four more maps in the store, the
  things of four levels, five kinds of enemies

## The buttons

- Left and right: Oscar walks. O (the Z key): he jumps; held longer, he
  jumps higher.
- Up and X: Oscar becomes a bat. O: a beat of the wings. Down: the bat
  dives. Down and X: Oscar again.
- X: a blow of the staff, once Oscar has it.

## The program

| Tab | Lines | New functions |
|---|---|---|
| data | 395 |  |
| main | 123 |  |
| level | 239 |  |
| objects | 175 |  |
| enemies | 262 |  |
| staff | 78 |  |
| oscar | 333 |  |
| bat | 193 |  |
| hud | 78 |  |

Tokens: 4075 of 8192.

## Lines that are not in the finished game

A later step replaces them:

- main: `new_game()`
- main: `draw_oscar()`
- objects: `enter(level%levels+1)`
- objects: `enter(level)`

## Run it

In PICO-8, from this folder: `load dreadcastle_09.p8`, then `run`.
