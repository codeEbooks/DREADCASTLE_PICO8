# A beat every frame

Step 04 (`chain/04-bat`), where it breaks: a mistake made on purpose.

The beat of the wings asks whether O is down, not whether it has just
been pressed.

## What changes

In the `bat` tab of the cartridge (tab 5 in the code editor of PICO-8):

```lua
 if pressed(4) then
```

becomes

```lua
 if held(4) then
```

## What you see

Tap O, and all is as it should be. Hold it: the bat goes straight up
while the bar of his energy empties, in less than half a second; then,
in a puff of smoke, he is Oscar again, in the air, and falls.

## Why

`pressed` is true only in the frame in which a button goes down; `held`
is true in every frame in which it is down, sixty times a second. A beat
is a thing that happens once: asked with `held`, it happens again at
every frame of the press, each time with its cost and its push up. It is
the difference between `btnp` and `btn`.

## How the test stops it

The test of step 04 (`tools/verify_chain.py`) plays the step and the
finished game, without what the step has not got yet, with the same
buttons, and compares them at every frame: with this change they part at
frame 43 of the route `held`.

Measured in PICO-8, in the step as it is and here:

- his energy after O held for 30 frames, half a second: 23 in the step,
  0 here
- still a bat then: true in the step, false here
- how many lines he has risen: 6 in the step, 17 here

The screen, as PICO-8 drew it: `04x-o-held.png` (in
`variants/04-bat/evidence/`; the same screen of the step as it is has
`-step` in its name).

The cartridge with the mistake is `dreadcastle_04x.p8`, in this folder.
To repair it, undo the change above.
