# A night worth more

Step 12 (`chain/12-title-and-ends`), a guided variant.

At a gate each step of the night that is left is worth 100 points
instead of 50.

## What changes

In the `states` tab of the cartridge (tab 11 in the code editor of
PICO-8):

```lua
night_score=5
```

becomes

```lua
night_score=10
```

## Where

`night_score` is what `tally` adds to `score` for each step of the night
left when Oscar is through a gate. The HUD writes a 0 after `score`: 5
is shown as 50 points.

## What you see

In the count at the gate the points go up twice as fast for each notch
of the night that empties: a fast crossing is worth more than the
heirlooms.

## Limits

A number of PICO-8 stays under 32,768, and `score` is kept without its
last 0 so that 327,670 points fit. A `night_score` in the thousands
would pass that in a few gates.

## What depends on it

`count_tick` is how many frames each notch takes in the count.

## How it was proved

PICO-8 0.2.7 played, without a window and with the same buttons, this
cartridge and the finished game with the same change, without what step
12 has not got yet (`tools/make_variants.py`): the same numbers at every
frame, on 2 routes, 5472 frames.

Against the finished game as it is, it parts at frame 2494 of the route
`beyond1`.

Measured in PICO-8, in the step as it is and here:

- `score` when the second level opens, on the way of the game through
  the village, with 11 steps of the night left: 208 in the step, 263
  here

The cartridge with the change is `dreadcastle_12b.p8`, in this folder.
To go back, undo the change above.
