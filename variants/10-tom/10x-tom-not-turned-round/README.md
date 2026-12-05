# Tom not turned round

Step 10 (`chain/10-tom`), where it breaks: a mistake made on purpose.

Tom's picture is drawn without being asked which way he faces.

## What changes

In the `tom` tab of the cartridge (tab 6 in the code editor of PICO-8):

```lua
  t_y-24,3,3,t_face<0)
```

becomes

```lua
  t_y-24,3,3)
```

## What you see

From the first frame of the fight Tom is drawn the wrong way round: he
looks away from Oscar, and comes at him backwards. When he turns and
goes to the right he is drawn as he should be.

## Why

Tom has pictures looking one way only. The last number of `spr`, here
`t_face<0`, says whether to draw the picture mirrored; left out, it is
`false`, and he is drawn always the same way. `t_face` is still right,
and the fight goes as it should: only the screen is wrong, so a test
that looked only at the numbers of the game would not see it.

## How the test stops it

The test of step 10 (`tools/verify_chain.py`) plays the step and the
finished game, without what the step has not got yet, with the same
buttons, and compares them at every frame: with this change they part at
frame 2400 of the route `tour8`.

Measured in PICO-8, in the step as it is and here:

- `t_face` in the first frame of the fight (-1: he faces left, towards
  Oscar): -1 in the step, -1 here
- the highest line of his feet in a leap: 49 in the step, 49 here: the
  fight is the same

The screen, as PICO-8 drew it: `10x-tom.png` (in
`variants/10-tom/evidence/`; the same screen of the step as it is has
`-step` in its name).

The cartridge with the mistake is `dreadcastle_10x.p8`, in this folder.
To repair it, undo the change above.
