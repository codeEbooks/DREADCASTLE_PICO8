# Tom's theme in the village

Step 11 (`chain/11-music`), a guided variant.

The levels play the theme of Tom Darkfang instead of the theme of the
game.

## What changes

In the `data` tab of the cartridge (tab 0 in the code editor of PICO-8):

```lua
theme=0
```

becomes

```lua
theme=8
```

## Where

`theme` is the number of the music pattern where the theme of the game
begins; `tom_theme`, 8, is where Tom's begins. `start_music` plays
`theme` every time a level opens.

## What you see

Nothing changes on the screen. From the first level the music is the one
of the throne room; in the throne room it is the same again.

## Limits

A pattern from 0 to 63. The cartridge has 20: the theme of the game from
0, Tom's from 8, the three jingles of step 12 from 17. A pattern with no
sounds in it plays nothing.

## What depends on it

Only `start_music` reads `theme`.

## How it was proved

PICO-8 0.2.7 played, without a window and with the same buttons, this
cartridge and the finished game with the same change, without what step
11 has not got yet (`tools/make_variants.py`): the same numbers at every
frame, on 1 route, 2445 frames.

Against the finished game as it is, it parts at frame 1 of the route
`tour1`.

Measured in PICO-8, in the step as it is and here:

- what the program asks of `music` when a game begins (pattern, fade,
  channels): m0.0.7 in the step, m8.0.7 here

The cartridge with the change is `dreadcastle_11a.p8`, in this folder.
To go back, undo the change above.
