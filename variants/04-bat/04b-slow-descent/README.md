# A slow descent

Step 04 (`chain/04-bat`), a guided variant.

The bat comes down at 0.19 pixels a frame at most, instead of 0.52.

## What changes

In the `bat` tab of the cartridge (tab 5 in the code editor of PICO-8):

```lua
bat_fall=0x0.85    -- top fall
```

becomes

```lua
bat_fall=0x0.3    -- top fall
```

## Where

`bat_fall` is the top speed of his fall when Down is not held, in pixels
a frame: `0x0.85` is 133/256, `0x0.3` is 3/16.

## What you see

Wings still, the bat glides: from 20 lines up he takes two seconds to
come down instead of one, so fewer beats keep him in the air and the
energy lasts longer. Down held, he dives as fast as before.

## Limits

At 0 he never comes down by himself: only Down brings him to the ground.
`dive_max`, the top speed of the dive, is 1.25: a fall faster than that
would be faster than the dive.

## What depends on it

`bat_grav`, what the fall gains each frame, is the same: he gets to the
lower top speed sooner.

## How it was proved

PICO-8 0.2.7 played, without a window and with the same buttons, this
cartridge and the finished game with the same change, without what step
04 has not got yet (`tools/make_variants.py`): the same numbers at every
frame, on 2 routes, 4188 frames.

Against the finished game as it is, it parts at frame 810 of the route
`jumps1`.

Measured in PICO-8, in the step as it is and here:

- how many lines four beats lift him: 20 in the step, 20 here
- frames from the fourth beat to the ground, the wings still: 60 in the
  step, 123 here

The cartridge with the change is `dreadcastle_04b.p8`, in this folder.
To go back, undo the change above.
