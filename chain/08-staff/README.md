# Step 08 - staff

Dreadcastle for PICO-8 0.2.7: step 8 of 13 of the chain of the book.

## What you see

At the beginning of the wood Oscar finds the staff of the count, and
keeps it. With X he strikes: an enemy struck goes in a puff of smoke.

## What is new

- the staff tab
- the enemies that are gone, and their smoke

## The buttons

- Left and right: Oscar walks. O (the Z key): he jumps; held longer, he
  jumps higher.
- Up and X: Oscar becomes a bat. O: a beat of the wings. Down: the bat
  dives. Down and X: Oscar again.
- X: a blow of the staff, once Oscar has it.

## The program

| Tab | Lines | New functions |
|---|---|---|
| data | 255 |  |
| main | 120 |  |
| level | 234 |  |
| objects | 175 |  |
| enemies | 262 |  |
| staff | 78 | `strike`, `draw_staff` |
| oscar | 333 |  |
| bat | 193 |  |
| hud | 78 |  |

Tokens: 3996 of 8192.

## Lines that are not in the finished game

A later step replaces them:

- main: `new_game()`
- main: `draw_oscar()`
- objects: `enter(level%levels+1)`
- objects: `enter(level)`

## Run it

In PICO-8, from this folder: `load dreadcastle_08.p8`, then `run`.
