# A game that plays itself

Step 12 (`chain/12-title-and-ends`), where it breaks: a mistake made on
purpose.

After the count at a gate the game does not go back to the state in
which Oscar plays.

## What changes

In the `states` tab of the cartridge (tab 11 in the code editor of
PICO-8):

```lua
  if tally() then
   state=0
   enter(level+1)
```

becomes

```lua
  if tally() then
   enter(level+1)
```

## What you see

The count at the first gate ends and the card of the second level comes;
behind it nobody plays. Oscar and the enemies stand still while the
night of the new level is counted down into points; three seconds later
the card of the third level comes, and so on, a level every three
seconds and a quarter. After the eighth PICO-8 stops with a runtime
error.

## Why

`state` says what the game is doing: 0, Oscar plays; 2, the count at a
gate. `_update60` leaves Oscar and the enemies still while `state` is
more than 0. The count ends, the next level is entered, and nobody says
that the count is over: when the card of the new level is gone the
program is still counting, and this level has a full night to count.
Then the next, and the next: after the eighth it asks for a ninth, there
is none, and PICO-8 stops as in experiment 09x.

## How the test stops it

The test of step 12 (`tools/verify_chain.py`) plays the step and the
finished game, without what the step has not got yet, with the same
buttons, and compares them at every frame: with this change they part at
frame 2606 of the route `beyond1`.

Measured in PICO-8, in the step as it is and here:

- frames from the end of the way through the village to the second
  level: 72 in the step, 72 here
- to the third level, with no button pressed: 268 here; never in the
  step
- to the eighth: 1248 here

What PICO-8 writes when it stops:

```
runtime error line 55 tab 2
reload(0x8000,store+starts[n],
attempt to perform arithmetic on field '?' (a nil value)
in fetch line 55 (tab 2)
```

The screen, as PICO-8 drew it: `12x-no-one-plays.png` (in
`variants/12-title-and-ends/evidence/`; the same screen of the step as
it is has `-step` in its name).

The cartridge with the mistake is `dreadcastle_12x.p8`, in this folder.
To repair it, undo the change above.
