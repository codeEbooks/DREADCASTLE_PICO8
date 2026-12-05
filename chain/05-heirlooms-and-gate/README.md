# Step 05 - heirlooms-and-gate

Dreadcastle for PICO-8 0.2.7: step 5 of 13 of the chain of the book.

## What you see

The three heirlooms of a level: with the last one its gate opens. The
lantern, where Oscar comes back to after a fall. The night, that goes
by in the HUD. Through the gate, the second level, the churchyard,
announced by its card.

## What is new

- the objects tab: heirlooms, lantern, gate, night
- the card between two levels
- the second level, still a plain map in the cartridge: `reload` brings
  it where the game reads it
- the whole HUD

## The buttons

- Left and right: Oscar walks. O (the Z key): he jumps; held longer, he
  jumps higher.
- Up and X: Oscar becomes a bat. O: a beat of the wings. Down: the bat
  dives. Down and X: Oscar again.

## The program

| Tab | Lines | New functions |
|---|---|---|
| data | 102 |  |
| main | 101 | `draw_card`, `centre` |
| level | 96 |  |
| objects | 155 | `on_tile`, `touch_things`, `open_gate`, `relic_of`, `draw_things`, `new_night`, `tick_night` |
| oscar | 308 |  |
| bat | 191 |  |
| hud | 76 |  |

Tokens: 2352 of 8192.

## Lines that are not in the finished game

A later step replaces them:

- main: `new_game()`
- main: `draw_oscar()`
- level: `reload(map_at,map_at+`
- level: `(n-1)*map_size,map_size)`
- objects: `enter(level%levels+1)`
- objects: `enter(level)`
- oscar: `return btn(b)`
- oscar: `return btnp(b)`
- oscar: `if pressed(4) then`

## Run it

In PICO-8, from this folder: `load dreadcastle_05.p8`, then `run`.
