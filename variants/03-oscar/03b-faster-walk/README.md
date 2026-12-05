# A faster walk

Step 03 (`chain/03-oscar`), a guided variant.

Oscar walks at 1 pixel a frame instead of 0.625.

## What changes

In the `oscar` tab of the cartridge (tab 3 in the code editor of
PICO-8):

```lua
walk_max=0x0.a     -- top speed
```

becomes

```lua
walk_max=0x1     -- top speed
```

## Where

`walk_max` is the top speed of his walk, in pixels a frame: `0x0.a` is
10/16, 0.625.

## What you see

He crosses the screen in two seconds instead of three and a half. He
gets to his top speed later, because `walk_accel`, what he gains each
frame, is the same.

## Limits

The camera follows him one pixel a frame (`follow`): up to 1 it keeps
up; faster than that, Oscar leaves it behind and walks out of the
screen.

## What depends on it

`animate` moves his legs by his speed: they go faster too.

## How it was proved

PICO-8 0.2.7 played, without a window and with the same buttons, this
cartridge and the finished game with the same change, without what step
03 has not got yet (`tools/make_variants.py`): the same numbers at every
frame, on 2 routes, 4188 frames.

Against the finished game as it is, it parts at frame 49 of the route
`jumps1`.

Measured in PICO-8, in the step as it is and here:

- his speed after 60 frames of Right, in pixels a frame: 0.625 in the
  step, 1 here
- where he is then: column 44 in the step, 53 here

The cartridge with the change is `dreadcastle_03b.p8`, in this folder.
To go back, undo the change above.
