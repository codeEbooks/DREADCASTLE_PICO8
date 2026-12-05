# A slower blow

Step 08 (`chain/08-staff`), a guided variant.

A blow of the staff lasts 24 frames instead of 12.

## What changes

In the `staff` tab of the cartridge (tab 5 in the code editor of
PICO-8):

```lua
blow_frames=12
```

becomes

```lua
blow_frames=24
```

## Where

`blow_frames` is how long a blow lasts. `o_blow` counts it down; the
staff strikes while the count is between `strike_first`, 8, and
`strike_last`, 5.

## What you see

Oscar holds the staff up for a quarter of a second before it comes down,
instead of for a moment: an enemy that is coming must be struck earlier.
The end of the blow is as long as before.

## Limits

Under 5 the count never gets to the frames in which the staff strikes:
with 4 it is drawn and hits nothing. While a blow lasts Oscar cannot
jump, so a long blow keeps him on the ground.

## What depends on it

`draw_staff` chooses the picture of the staff from the same count.

## How it was proved

PICO-8 0.2.7 played, without a window and with the same buttons, this
cartridge and the finished game with the same change, without what step
08 has not got yet (`tools/make_variants.py`): the same numbers at every
frame, on 2 routes, 3795 frames.

Against the finished game as it is, it parts at frame 1111 of the route
`jumps3`.

Measured in PICO-8, in the step as it is and here:

- frames a blow lasts after the press of X: 12 in the step, 24 here
- of these, frames before the staff can strike: 4 in the step, 16 here

The cartridge with the change is `dreadcastle_08a.p8`, in this folder.
To go back, undo the change above.
