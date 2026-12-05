# Another name

Step 01 (`chain/01-village-at-night`), a guided variant.

The first level has another name in the last row of the HUD.

## What changes

In the `data` tab of the cartridge (tab 0 in the code editor of PICO-8):

```lua
 "village of mortals",
```

becomes

```lua
 "village of ghosts",
```

## Where

`names` is the list of the names of the levels, one for each level, in
order. Step 01 has one level and one name.

## What you see

In the last row of the screen, after the number of the level, `village
of ghosts`. On the kept screen only the letters that are different
change.

## Limits

PICO-8 writes capital letters only, whatever is typed. A letter is 4
pixels wide: after the number of the level there is room for 23 letters
before the score, which is drawn over a longer name.

## What depends on it

`draw_hud` writes `names[level]`; from step 05 the card that opens a
level writes it too.

## How it was proved

PICO-8 0.2.7 played, without a window and with the same buttons, this
cartridge and the finished game with the same change, without what step
01 has not got yet (`tools/make_variants.py`): the same numbers at every
frame, on 1 route, 3 frames.

The test of step 01 does not look at the three rows of the HUD, which in
the first steps is not the HUD of the finished game: this change is
proved by the facts below.

Measured in PICO-8, in the step as it is and here:

- `names[1]`: "village of mortals" in the step, "village of ghosts" here

The screen, as PICO-8 drew it: `01b-village.png` (in
`variants/01-village-at-night/evidence/`; the same screen of the step as
it is has `-step` in its name).

The cartridge with the change is `dreadcastle_01b.p8`, in this folder.
To go back, undo the change above.
