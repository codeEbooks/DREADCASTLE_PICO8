# A watchman at the start

Step 06 (`chain/06-enemies`), a guided variant.

The first watchman of the village walks between the crate and the pile
of crates, just after the start, instead of beyond the pile.

## What changes

In the `data` tab of the cartridge (tab 0 in the code editor of PICO-8):

```lua
watchman,188,147,229,72,1
```

becomes

```lua
watchman,104,84,124,72,1
```

## Where

In the list of the enemies of the village, one for each line: its kind,
where its middle begins, the left and the right end of its walk, the
line of its feet, and which way it looks at first (1: right).

## What you see

A watchman goes up and down between the first crate and the pile: Oscar
meets him as soon as he is over the crate.

## Limits

A watchman does not look at the tiles: he walks from one end to the
other even through a wall, so the two ends must be chosen on open
ground. His middle is 4 pixels from his edges: here the crate ends at
column 79 and the pile begins at 128.

## What depends on it

`read_enemies` reads the list when the level opens; the line of the
feet, 72, is the street.

## How it was proved

PICO-8 0.2.7 played, without a window and with the same buttons, this
cartridge and the finished game with the same change, without what step
06 has not got yet (`tools/make_variants.py`): the same numbers at every
frame, on 2 routes, 4188 frames.

Against the finished game as it is, it parts at frame 1 of the route
`jumps1`.

Measured in PICO-8, in the step as it is and here:

- where the first watchman begins: column 188 in the step, 104 here
- the leftmost column he gets to in 400 frames: 147 in the step, 84 here
- the rightmost: 229 in the step, 124 here

The screen, as PICO-8 drew it: `06a-start.png` (in
`variants/06-enemies/evidence/`; the same screen of the step as it is
has `-step` in its name).

The cartridge with the change is `dreadcastle_06a.p8`, in this folder.
To go back, undo the change above.
