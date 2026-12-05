# Smoke that stays

Step 08 (`chain/08-staff`), where it breaks: a mistake made on purpose.

The smoke of a struck enemy is started, and never counted down.

## What changes

In the `enemies` tab of the cartridge (tab 4 in the code editor of
PICO-8):

```lua
  if e.gone then
   if (e.puff>0) e.puff-=1
  elseif not e.far then
```

becomes

```lua
  if e.gone then
  elseif not e.far then
```

## What you see

An enemy struck by the staff goes up in a puff of smoke, and the puff
stays where it is: after four blows four puffs hang in the wood where
the enemies were, for as long as the level lasts.

## Why

`strike` sets `e.puff` to 14, the frames of the smoke, and
`draw_enemies` draws the smoke while it is more than 0. Counting it down
is the work of `move_enemies`, one frame at a time: without that line it
stays 14 for ever. A count that is set and never counted is a thing that
never ends.

## How the test stops it

The test of step 08 (`tools/verify_chain.py`) plays the step and the
finished game, without what the step has not got yet, with the same
buttons, and compares them at every frame: with this change they part at
frame 240 of the route `tour3`.

Measured in PICO-8, in the step as it is and here:

- enemies struck on the way of the game through the wood, after 760
  frames: 4 in the step, 4 here
- of these, the ones whose smoke is still counted: 0 in the step, 4 here

The screen, as PICO-8 drew it: `08x-after-four-blows.png` (in
`variants/08-staff/evidence/`; the same screen of the step as it is has
`-step` in its name).

The cartridge with the mistake is `dreadcastle_08x.p8`, in this folder.
To repair it, undo the change above.
