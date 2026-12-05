# Tom's pictures on the last rows

Workshop, step 01 (`workshop/01-open-a-level`), a guided variant.

Tom's pictures open in the last three rows of the sheet, not in rows 10
to 12.

## What changes

In the `workshop` tab of the cartridge (tab 1 in the code editor of
PICO-8):

```lua
tom_at=0x1400
```

becomes

```lua
tom_at=0x1a00
```

## Where

`tom_at` is the address where `open` puts Tom's pictures. The sheet
begins at address 0, and a row of sixteen sprites takes 512 bytes,
`0x200`: `0x1400` is where row 10 begins, with sprite 160; `0x1a00` is
where row 13 begins, with sprite 208.

## What you see

Open a level, press Esc twice and go to the sprite editor. Tab 3 of the
sheet shows rows 12 to 15: Tom's pictures fill the last three. Rows 10
to 12, where they were, are empty. The tiles of the place, their flags
and the map are where they were.

## Limits

Tom's pictures are three rows, 1,536 bytes: from `0x1a00` they end
where the sheet ends, at `0x1fff`. The map of the level begins at
`0x2000`, and `open` puts Tom's pictures after the map: with `0x1c00`
their last row lies over the first four rows of the map, and 512 bytes
of the map are no longer those of the level.

## What depends on it

In this step only `open` uses `tom_at`. In step 02 `close` packs Tom's
pictures from the same address: with the same change there, a level
packed back as it is leaves the game as it was, byte for byte, and a
change to Tom's pictures goes into the game as it does in the step. The
game has a `tom_at` of its own, in its own cartridge: where the
workshop shows Tom's pictures changes nothing in the game.

## How it was proved

PICO-8 0.2.7 ran this cartridge on a copy of the finished game, without
a window and then in one, and measured what is said above
(`tools/make_workshop_variants.py`).

Measured in PICO-8, in the step as it is and here:

- the row of the sheet where Tom's pictures begin: 10 in the step, 13
  here
- the first of their sprites: 160 in the step, 208 here

The screen, as PICO-8 drew it: `01a-sprite-editor-tab-3.png` (in
`workshop/variants/evidence/`; the same screen of the step as it is has
`-step` in its name).

The cartridge with the change is `workshop_01a.p8`, in this folder,
with a copy of the finished game, `dreadcastle.p8`, for it to work on.
To go back, undo the change above.
