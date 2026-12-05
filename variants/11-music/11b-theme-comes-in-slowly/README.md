# The theme comes in slowly

Step 11 (`chain/11-music`), a guided variant.

When a level opens the theme grows from silence to its full sound in two
seconds.

## What changes

In the `sound` tab of the cartridge (tab 10 in the code editor of
PICO-8):

```lua
 music(theme,0,7)
```

becomes

```lua
 music(theme,2000,7)
```

## Where

In `start_music`. The second number of `music` is how long the music
takes to come in, in thousandths of a second.

## What you see

Nothing changes on the screen. At the card of each level the theme
begins softly and is at its full sound two seconds later.

## Limits

0 is at once. The theme begins again at every level, and with it the
fade: a very long one leaves the first seconds of each level almost
silent.

## What depends on it

The third number, 7, keeps channels 0, 1 and 2 for the music: it is
1+2+4. Step 13 puts the effects on channel 3.

## How it was proved

PICO-8 0.2.7 played, without a window and with the same buttons, this
cartridge and the finished game with the same change, without what step
11 has not got yet (`tools/make_variants.py`): the same numbers at every
frame, on 1 route, 2445 frames.

Against the finished game as it is, it parts at frame 1 of the route
`tour1`.

Measured in PICO-8, in the step as it is and here:

- what the program asks of `music` when a game begins (pattern, fade,
  channels): m0.0.7 in the step, m0.2000.7 here

The cartridge with the change is `dreadcastle_11b.p8`, in this folder.
To go back, undo the change above.
