# One jump only

Step 03 (`chain/03-oscar`), where it breaks: a mistake made on purpose.

When Oscar lands, the program does not write down that he is on the
ground again.

## What changes

In the `oscar` tab of the cartridge (tab 3 in the code editor of
PICO-8):

```lua
    o_vy=0
    o_ground=true
```

becomes

```lua
    o_vy=0
```

## What you see

The first jump is as it should be. When he comes down Oscar stays on the
street with the picture of the fall; he still goes left and right,
without moving his legs, and O does nothing any more.

## Why

`o_ground` is how the program remembers where he is: the jump begins
only `if o_ground`, and `animate` chooses the picture of the fall when
it is false. The landing puts his feet on the floor and stops his fall,
but the line that says so is gone: each frame he falls again from where
he stands, is put back on the floor, and still "is in the air".

## How the test stops it

The test of step 03 (`tools/verify_chain.py`) plays the step and the
finished game, without what the step has not got yet, with the same
buttons, and compares them at every frame: with this change they part at
frame 124 of the route `jumps1`.

Measured in PICO-8, in the step as it is and here:

- `o_ground` 80 frames after a jump, standing on the street again: true
  in the step, false here
- his picture then, `o_pic`: 1 in the step, 6 here
- how many lines he rises at the next press of O: 10 in the step, 0 here

The screen, as PICO-8 drew it: `03x-after-a-jump.png` (in
`variants/03-oscar/evidence/`; the same screen of the step as it is has
`-step` in its name).

The cartridge with the mistake is `dreadcastle_03x.p8`, in this folder.
To repair it, undo the change above.
