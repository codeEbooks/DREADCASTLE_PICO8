# Copied from nowhere

Step 07 (`chain/07-packed-levels`), where it breaks: a mistake made on
purpose.

Unpacking a level, a copy is taken from one byte nearer than where it
was packed from.

## What changes

In the `level` tab of the cartridge (tab 2 in the code editor of
PICO-8):

```lua
   local back=n%32+1
```

becomes

```lua
   local back=n%32
```

## What you see

The village opens as a heap of rubble: pieces of roofs and walls in the
wrong places, and tiles that are broken themselves. The street is still
whole, and Oscar stands on it.

## Why

The store keeps a repeat as two numbers: how many bytes, and how far
back they are. "How far" is kept less 1, because 0 would be no distance
at all, and `expand` must add the 1 back. Without it every short copy is
taken one byte too near, and a copy from distance 0 copies each byte
onto itself: whatever was in the memory stays there. From the first
wrong byte on, all that is copied from it is wrong too.

## How the test stops it

The test of step 07 (`tools/verify_chain.py`) plays the step and the
finished game, without what the step has not got yet, with the same
buttons, and compares them at every frame: with this change they part at
frame 30 of the route `tour1`.

Measured in PICO-8, in the step as it is and here:

- tiles of the map of the village that are 0, the empty tile, of 1,408:
  627 in the step, 708 here
- bytes of the sheet of its tiles equal to the byte after them, of
  3,583: 1626 in the step, 1403 here

The screen, as PICO-8 drew it: `07x-village.png` (in
`variants/07-packed-levels/evidence/`; the same screen of the step as it
is has `-step` in its name).

The cartridge with the mistake is `dreadcastle_07x.p8`, in this folder.
To repair it, undo the change above.
