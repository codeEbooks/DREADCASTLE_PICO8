# Step 01 - village-at-night

Dreadcastle for PICO-8 0.2.7: step 1 of 13 of the chain of the book.

## What you see

The first screen of the game, and nothing moves yet: the night sky with
its stars and its moon, the village, Oscar standing on the road, and
the first lines of the HUD: his health, the level, the points.

## What is new

- the cartridge itself: the sprites and the map of level 1 are in the
  sprite editor and in the map editor, as they are drawn
- `_init`, called once, and `_draw`, called for every frame
- `open_map` and `start_level`: the level and Oscar in their places,
  the colours of the night
- `sky`, `draw_level`, `draw_oscar`, `draw_hud`

## The buttons

None yet.

## The program

| Tab | Lines | New functions |
|---|---|---|
| data | 62 | new tab |
| main | 36 | `_init`, `new_game`, `enter`, `_draw` |
| level | 56 | `open_map`, `start_level`, `sky`, `draw_level` |
| oscar | 24 | `new_oscar`, `draw_oscar` |
| hud | 40 | `bar`, `draw_hud` |

Tokens: 449 of 8192.

## Lines that are not in the finished game

A later step replaces them:

- main: `new_game()`
- main: `open_map(n)`
- main: `draw_oscar()`

## Run it

In PICO-8, from this folder: `load dreadcastle_01.p8`, then `run`.
