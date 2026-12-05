# Step 10 - tom

Dreadcastle for PICO-8 0.2.7: step 10 of 13 of the chain of the book.

## What you see

Behind the last gate, the arena: Tom Darkfang. He growls, leaps and
charges; eight blows of the staff and he runs away.

## What is new

- the tom tab
- his pictures in the store, opened where the big sprites are

## The buttons

- Left and right: Oscar walks. O (the Z key): he jumps; held longer, he
  jumps higher.
- Up and X: Oscar becomes a bat. O: a beat of the wings. Down: the bat
  dives. Down and X: Oscar again.
- X: a blow of the staff, once Oscar has it.

## The program

| Tab | Lines | New functions |
|---|---|---|
| data | 412 |  |
| main | 137 |  |
| level | 252 |  |
| objects | 182 |  |
| enemies | 262 |  |
| staff | 78 |  |
| tom | 309 | `enter_arena`, `arena_card`, `reset_tom`, `tom_dx`, `growl`, `fight_tom`, `strike_tom`, `touch_tom`, `tom_runs`, `tint`, `draw_tom` |
| oscar | 333 |  |
| bat | 193 |  |
| hud | 86 |  |

Tokens: 4868 of 8192.

## Lines that are not in the finished game

A later step replaces them:

- main: `new_game()`
- main: `draw_oscar()`
- objects: `enter(level%levels+1)`
- objects: `enter(level)`
- tom: `new_game()`

## Run it

In PICO-8, from this folder: `load dreadcastle_10.p8`, then `run`.
