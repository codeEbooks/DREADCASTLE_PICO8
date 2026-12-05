# Step 02 - scrolling

Dreadcastle for PICO-8 0.2.7: step 2 of 13 of the chain of the book.

## What you see

The same screen, and now the view moves over the whole level: 128
columns of tiles, eight screens.

## What is new

- `_update60`, called sixty times a second
- `btn`: the buttons
- `cam`, the column of pixels the view begins from, and `camera`

## The buttons

- Left and right: the view moves.

## The program

| Tab | Lines | New functions |
|---|---|---|
| data | 62 |  |
| main | 42 | `_update60` |
| level | 56 |  |
| oscar | 24 |  |
| hud | 40 |  |

Tokens: 475 of 8192.

## Lines that are not in the finished game

A later step replaces them:

- main: `new_game()`
- main: `open_map(n)`
- main: `if (btn(0)) cam-=2`
- main: `if (btn(1)) cam+=2`
- main: `cam=mid(0,cam,cam_max)`
- main: `draw_oscar()`

## Run it

In PICO-8, from this folder: `load dreadcastle_02.p8`, then `run`.
