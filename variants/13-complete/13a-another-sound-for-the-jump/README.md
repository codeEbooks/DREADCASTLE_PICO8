# Another sound for the jump

Step 13 (`chain/13-complete`), a guided variant.

A jump makes the sound of a moth being eaten.

## What changes

In the `data` tab of the cartridge (tab 0 in the code editor of PICO-8):

```lua
fx_jump=1
```

becomes

```lua
fx_jump=4
```

## Where

`fx_jump` is the number of the effect of the jump in the list `fx`; 4 is
`fx_moth`. `effect` reads the fourth line of `fx`: sound 60, from note
8, 7 notes.

## What you see

Nothing changes on the screen. Each jump sounds like the bat catching a
moth.

## Limits

A number from 1 to 15, the lines of `fx`.

## What depends on it

Only the jump reads `fx_jump`; the moth still has its sound.

## How it was proved

PICO-8 0.2.7 played, without a window and with the same buttons, this
cartridge and the finished game with the same change, without what step
13 has not got yet (`tools/make_variants.py`): the same numbers at every
frame, on 2 routes, 4188 frames.

Against the finished game as it is, it parts at frame 81 of the route
`jumps1`.

Measured in PICO-8, in the step as it is and here:

- what the program asks of `sfx` at a jump (sound, channel, first note,
  how many notes): s56.3.22.10 in the step, s60.3.8.7 here

The cartridge with the change is `dreadcastle_13a.p8`, in this folder.
To go back, undo the change above.
