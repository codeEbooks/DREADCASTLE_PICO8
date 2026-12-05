# The chalice on the street

Step 05 (`chain/05-heirlooms-and-gate`), a guided variant.

The first heirloom of the village is on the street, a few steps from the
start, instead of on the awning.

## What changes

In the `data` tab of the cartridge (tab 0 in the code editor of PICO-8):

```lua
relic,22,5
```

becomes

```lua
relic,6,8
```

## Where

In `lists`, the things of each level, one for each line: what it is, its
column and its row in tiles. The first list is the village; this line is
its first heirloom.

## What you see

The first heirloom floats over the street a little to the right of the
start: Oscar takes it walking, in less than a second, and its place in
the HUD fills. The awning where it was is empty.

## Limits

Columns go from 0 to 127 and rows from 0 to 10; row 8 is the one just
above the street. An heirloom inside a wall, or higher than the bat can
fly, cannot be taken, and the gate does not open without all three.

## What depends on it

`read_things` reads the list when the level opens; the order of the
lines of the heirlooms is the order of their places in the HUD.

## How it was proved

PICO-8 0.2.7 played, without a window and with the same buttons, this
cartridge and the finished game with the same change, without what step
05 has not got yet (`tools/make_variants.py`): the same numbers at every
frame, on 2 routes, 4097 frames.

Against the finished game as it is, it parts at frame 30 of the route
`jumps1`.

Measured in PICO-8, in the step as it is and here:

- heirlooms taken after 80 frames of Right from the start: 0 in the
  step, 1 here
- frames before the first one is taken (80: not taken): 80 in the step,
  57 here

The screen, as PICO-8 drew it: `05a-street.png` (in
`variants/05-heirlooms-and-gate/evidence/`; the same screen of the step
as it is has `-step` in its name).

The cartridge with the change is `dreadcastle_05a.p8`, in this folder.
To go back, undo the change above.
