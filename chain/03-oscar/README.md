# Step 03 - oscar

Dreadcastle for PICO-8 0.2.7: step 3 of 13 of the chain of the book.

## What you see

Oscar walks, jumps and lands. Walls stop him, he climbs slopes and
stands on roofs; in a pit he goes back to the start. The view follows
him.

## What is new

- the oscar tab: speed and friction, the jump and its weight, the solid
  tiles and the surfaces
- the flags of the tiles (`fget`) and the map read by the program
  (`mget`)
- `follow`: the camera keeps Oscar near the middle of the screen
- his pictures: walking, jumping, falling

## The buttons

- Left and right: Oscar walks. O (the Z key): he jumps; held longer, he
  jumps higher.

## The program

| Tab | Lines | New functions |
|---|---|---|
| data | 62 |  |
| main | 47 |  |
| level | 73 | `follow` |
| oscar | 259 | `update_oscar`, `held`, `pressed`, `push_across`, `move_vampire`, `speed_step`, `move_x`, `solid`, `blocked`, `bump_head`, `surface`, `animate` |
| hud | 40 |  |

Tokens: 1122 of 8192.

## Lines that are not in the finished game

A later step replaces them:

- main: `new_game()`
- main: `open_map(n)`
- main: `draw_oscar()`
- oscar: `return btn(b)`
- oscar: `return btnp(b)`
- oscar: `if pressed(4) then`

## Run it

In PICO-8, from this folder: `load dreadcastle_03.p8`, then `run`.
