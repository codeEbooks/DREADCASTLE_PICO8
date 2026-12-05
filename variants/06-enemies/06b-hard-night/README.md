# A hard night

Step 06 (`chain/06-enemies`), a guided variant.

A touch takes four notches of health instead of two.

## What changes

In the `enemies` tab of the cartridge (tab 4 in the code editor of
PICO-8):

```lua
hit_damage=2   -- notches lost
```

becomes

```lua
hit_damage=4   -- notches lost
```

## Where

`hit_damage` is how many of the eight notches of the health a touch
takes away.

## What you see

After the first touch half of the bar beside the heart is gone; the
second touch sends Oscar back to the door of the level, or to the
lantern if it is lit.

## Limits

With 8 or more one touch is enough. With 1 he can be touched eight
times. With 0 the enemies take nothing, though they still throw him
back.

## What depends on it

From step 07 the brambles and the will-o'-the-wisps take the same
notches: they call the same `hurt`.

## How it was proved

PICO-8 0.2.7 played, without a window and with the same buttons, this
cartridge and the finished game with the same change, without what step
06 has not got yet (`tools/make_variants.py`): the same numbers at every
frame, on 2 routes, 4097 frames.

Against the finished game as it is, it parts at frame 563 of the route
`jumps1`.

Measured in PICO-8, in the step as it is and here:

- his health after the first touch, of 8: 6 in the step, 4 here

The cartridge with the change is `dreadcastle_06b.p8`, in this folder.
To go back, undo the change above.
