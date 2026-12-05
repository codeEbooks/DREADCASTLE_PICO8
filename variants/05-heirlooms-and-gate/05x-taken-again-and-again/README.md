# Taken again and again

Step 05 (`chain/05-heirlooms-and-gate`), where it breaks: a mistake made
on purpose.

An heirloom is counted, but the program does not write down that it has
been taken.

## What changes

In the `objects` tab of the cartridge (tab 3 in the code editor of
PICO-8):

```lua
   got[i]=true
   found+=1
```

becomes

```lua
   found+=1
```

## What you see

When Oscar touches the first heirloom it stays where it is, and for as
long as he touches it the points go up by 500 at every frame. The three
places of the HUD stay empty. After three frames the gate at the end of
the village is open, with the heirlooms still in their places.

## Why

`got[i]` is the memory of each heirloom. `touch_things` runs at every
frame, and asks `not got[i]` before counting: without the line that sets
it, the same heirloom is new at every frame in which Oscar touches it.
`found` passes 3 in three frames: the gate opens when it is exactly 3,
and lets him through only while it is exactly 3.

## How the test stops it

The test of step 05 (`tools/verify_chain.py`) plays the step and the
finished game, without what the step has not got yet, with the same
buttons, and compares them at every frame: with this change they part at
frame 369 of the route `tour1`.

Measured in PICO-8, in the step as it is and here:

- `found` a moment after he has got to the first heirloom: 1 in the
  step, 18 here
- `score` then: 50 in the step, 900 here
- the tile of the gate then (0: open): 120 in the step, 0 here

The screen, as PICO-8 drew it: `05x-at-the-chalice.png` (in
`variants/05-heirlooms-and-gate/evidence/`; the same screen of the step
as it is has `-step` in its name).

The cartridge with the mistake is `dreadcastle_05x.p8`, in this folder.
To repair it, undo the change above.
