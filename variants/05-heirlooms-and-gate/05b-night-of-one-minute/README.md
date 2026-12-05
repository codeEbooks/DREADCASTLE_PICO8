# A night of one minute

Step 05 (`chain/05-heirlooms-and-gate`), a guided variant.

Each of the sixteen steps of the night lasts 225 frames instead of 450:
the night lasts one minute instead of two.

## What changes

In the `objects` tab of the cartridge (tab 3 in the code editor of
PICO-8):

```lua
night_step=450
```

becomes

```lua
night_step=225
```

## Where

`night_step` is how many frames one notch of the bar of the night lasts;
`night_steps`, 16, is how many notches there are. 450 frames are seven
seconds and a half.

## What you see

The bar of the night in the HUD empties twice as fast. At its end, in
this step, the level begins again from its door.

## Limits

With 60 a notch is a second and the night 16 seconds. A number of PICO-8
stays under 32,768: 32,767 frames a notch is the longest night, more
than two hours.

## What depends on it

From step 12 the points of the gate count the notches that are left, not
the frames: a shorter night is worth the same.

## How it was proved

PICO-8 0.2.7 played, without a window and with the same buttons, this
cartridge and the finished game with the same change, without what step
05 has not got yet (`tools/make_variants.py`): the same numbers at every
frame, on 2 routes, 6044 frames.

Against the finished game as it is, it parts at frame 1 of the route
`night`.

Measured in PICO-8, in the step as it is and here:

- the frame in which the level begins again, Oscar still: 7200 in the
  step, 3600 here

The cartridge with the change is `dreadcastle_05b.p8`, in this folder.
To go back, undo the change above.
