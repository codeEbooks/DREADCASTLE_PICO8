# Rows and tiles the wrong way round

Workshop, step 01 (`workshop/01-open-a-level`), where it breaks: a
mistake made on purpose.

In `tiles` the numbers of the two loops are swapped: those of the loop
that goes along a row of the sheet and those of the loop that goes down
a tile.

## What changes

In the `workshop` tab of the cartridge (tab 1 in the code editor of
PICO-8):

```lua
  for x=y,y+60,4 do
   for i=x,x+448,64 do
```

becomes

```lua
  for x=y,y+448,64 do
   for i=x,x+60,4 do
```

## What you see

The menu answers `open: esc, then edit`, as if all were well. In the
sprite editor the tiles of the place are cut into strips: the eight
rows of each tile lie side by side, and each row of pixels of the sheet
holds two tiles. Tom's pictures, the flags and the map are right; but
the map editor draws the level with these tiles, and there it looks as
broken as they do.

## Why

The game keeps a sheet a tile after the other: the 4 bytes of the first
row of a tile, then the 4 of its second row, down to the eighth; then
the next tile. On the sheet, as PICO-8 draws it, the second row of a
tile is 64 bytes after its first, and the tile beside it is 4 bytes
after it. The two loops say so: `x` goes along the sixteen tiles of a
row, 4 bytes at a time, and `i` goes down the eight rows of a tile, 64
at a time. With the numbers swapped `x` goes down and `i` goes along:
the bytes are put on the sheet one after the other, as they come, and
what was kept as the eight rows of one tile is drawn as one row of
eight pieces.

## How the test stops it

The test of the workshop (`tools/verify_workshop.py`) opens a level
with each step and compares the memory of the cartridge with what the
level must be: with this change the sheet is not the one of the level.

Measured in PICO-8, in the step as it is and here:

- bytes of the sheet of the wood that are where they must be, of 3,584:
  3584 in the step, 859 here

The screen, as PICO-8 drew it: `01x-sprite-editor-tab-1.png` (in
`workshop/variants/evidence/`; the same screen of the step as it is has
`-step` in its name).

The cartridge with the mistake is `workshop_01x.p8`, in this folder,
with a copy of the finished game, `dreadcastle.p8`, for it to work on.
To repair it, undo the change above.
