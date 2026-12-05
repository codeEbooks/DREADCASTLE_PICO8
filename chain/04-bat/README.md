# Step 04 - bat

Dreadcastle for PICO-8 0.2.7: step 4 of 13 of the chain of the book.

## What you see

Oscar turns into a bat in a puff of smoke, and back. The bat flies as
long as it has energy, shown in the HUD; the moths give energy back,
and so does the ground.

## What is new

- the bat tab
- the things of a level written in the program, one on each line: for
  now, the moths
- the energy in the HUD

## The buttons

- Left and right: Oscar walks. O (the Z key): he jumps; held longer, he
  jumps higher.
- Up and X: Oscar becomes a bat. O: a beat of the wings. Down: the bat
  dives. Down and X: Oscar again.

## The program

| Tab | Lines | New functions |
|---|---|---|
| data | 74 |  |
| main | 58 |  |
| level | 76 |  |
| objects | 22 | `read_things` |
| oscar | 306 |  |
| bat | 191 | `new_bat`, `can_change`, `change`, `move_bat`, `eat_moth`, `animate_bat`, `twin`, `draw_moths` |
| hud | 50 |  |

Tokens: 1784 of 8192.

## Lines that are not in the finished game

A later step replaces them:

- main: `new_game()`
- main: `open_map(n)`
- main: `draw_oscar()`
- objects: `moths={}`
- oscar: `return btn(b)`
- oscar: `return btnp(b)`
- oscar: `if pressed(4) then`

## Run it

In PICO-8, from this folder: `load dreadcastle_04.p8`, then `run`.
