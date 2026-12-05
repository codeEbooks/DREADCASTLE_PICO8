# Half a village

Step 02 (`chain/02-scrolling`), a guided variant.

The camera stops in the middle of the level.

## What changes

In the `level` tab of the cartridge (tab 2 in the code editor of
PICO-8):

```lua
cam_max=896 -- 128 tiles wide
```

becomes

```lua
cam_max=448 -- 128 tiles wide
```

## Where

`cam_max` is the highest value of `cam`, the column of the level drawn
at the left edge of the screen: 896 is the width of the level, 128 tiles
of 8 pixels, less the 128 pixels of the screen.

## What you see

Going right, the picture stops when the screen shows the columns from
448 to 575: the second half of the village is never seen.

## Limits

From 0 (the camera does not move) to 896. Past 896 the screen shows what
is beyond the last column of the level: the columns of the next level,
kept beside it in the map.

## What depends on it

`start_level` and, from step 03, `follow` keep the camera under
`cam_max` too.

## How it was proved

PICO-8 0.2.7 played, without a window and with the same buttons, this
cartridge and the finished game with the same change, without what step
02 has not got yet (`tools/make_variants.py`): the same numbers at every
frame, on 1 route, 680 frames.

Against the finished game as it is, it parts at frame 225 of the route
`look`.

Measured in PICO-8, in the step as it is and here:

- `cam` after 500 frames of Right: 896 in the step, 448 here

The cartridge with the change is `dreadcastle_02b.p8`, in this folder.
To go back, undo the change above.
