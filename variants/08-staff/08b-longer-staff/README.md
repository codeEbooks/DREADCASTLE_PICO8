# A longer staff

Step 08 (`chain/08-staff`), a guided variant.

The staff strikes 20 pixels beyond the touch of an enemy instead of 9.

## What changes

In the `staff` tab of the cartridge (tab 5 in the code editor of
PICO-8):

```lua
strike_reach=9
```

becomes

```lua
strike_reach=20
```

## Where

`strike_reach` is how many pixels further than its own touch an enemy
can be and still be struck. A toad touches at 7 pixels: the staff gets
to 16 in the step, to 27 here.

## What you see

Enemies go up in smoke from more than a body away, before they can come
near. The staff is drawn as long as before: only what it reaches
changes.

## Limits

The reach is counted in front of Oscar only: an enemy behind him is
never struck, whatever the number. With 0 the staff strikes only what is
already touching him.

## What depends on it

From step 10 the same number is the reach of the staff on Tom Darkfang.

## How it was proved

PICO-8 0.2.7 played, without a window and with the same buttons, this
cartridge and the finished game with the same change, without what step
08 has not got yet (`tools/make_variants.py`): the same numbers at every
frame, on 2 routes, 2175 frames.

Against the finished game as it is, it parts at frame 7 of the route
`toad`.

Measured in PICO-8, in the step as it is and here:

- a toad 16 pixels in front of him, middle to middle, struck: true in
  the step, true here
- 20 pixels: false in the step, true here
- 27 pixels: false in the step, true here
- 28 pixels: false in the step, false here

The cartridge with the change is `dreadcastle_08b.p8`, in this folder.
To go back, undo the change above.
