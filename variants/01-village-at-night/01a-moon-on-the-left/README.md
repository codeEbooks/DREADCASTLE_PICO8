# The moon on the left

Step 01 (`chain/01-village-at-night`), a guided variant.

The moon is drawn 100 pixels further left, over the first roofs instead
of over the last ones.

## What changes

In the `data` tab of the cartridge (tab 0 in the code editor of PICO-8):

```lua
moon_x=106
```

becomes

```lua
moon_x=6
```

## Where

`moon_x` is the column of the screen where the 16 x 16 moon begins,
counted from the left edge: 0 is the edge, 112 is the last place where
the whole moon fits.

## What you see

The same night, with the moon near the left edge of the sky. Nothing
else moves: on the kept screen only the two places of the moon change,
the old one and the new one.

## Limits

From 0 to 112 the whole moon is on the screen; past 112 it is cut by the
right edge, and from 128 on it is not seen. The moon is drawn after the
stars and over them: a star under its new place is covered.

## What depends on it

`open_map` copies `moon_x` into `moon_at` when a level opens; `sky`
draws the moon there. In step 12 the title has a place of its own for
the moon.

## How it was proved

PICO-8 0.2.7 played, without a window and with the same buttons, this
cartridge and the finished game with the same change, without what step
01 has not got yet (`tools/make_variants.py`): the same numbers at every
frame, on 1 route, 3 frames.

Against the finished game as it is, it parts at frame 1 of the route
`still`.

Measured in PICO-8, in the step as it is and here:

- `moon_at`, the column of the screen where the moon is drawn: 106 in
  the step, 6 here

The screen, as PICO-8 drew it: `01a-village.png` (in
`variants/01-village-at-night/evidence/`; the same screen of the step as
it is has `-step` in its name).

The cartridge with the change is `dreadcastle_01a.p8`, in this folder.
To go back, undo the change above.
