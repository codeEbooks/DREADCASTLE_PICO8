# A higher jump

Step 03 (`chain/03-oscar`), a guided variant.

Oscar leaves the ground at 2 pixels a frame instead of 1.45.

## What changes

In the `oscar` tab of the cartridge (tab 3 in the code editor of
PICO-8):

```lua
jump_speed=0x1.72  -- going up
```

becomes

```lua
jump_speed=0x2  -- going up
```

## Where

`jump_speed` is his speed up in the frame in which he leaves the ground,
in pixels a frame. `0x1.72` is a number written in base 16 with a
fraction: 1 and 0x72/256, 1.445.

## What you see

The jump goes almost twice as high and lasts longer. With O let go early
it is still short, because `grav`, the pull when O is not held, is
stronger than `grav_hold`.

## Limits

The height grows with the square of the speed. The level is drawn for
the jump of the step: with this one Oscar can get to places meant for
the bat. `ceiling` keeps his feet from going above line 4 of the level.

## What depends on it

Nothing else reads `jump_speed`.

## How it was proved

PICO-8 0.2.7 played, without a window and with the same buttons, this
cartridge and the finished game with the same change, without what step
03 has not got yet (`tools/make_variants.py`): the same numbers at every
frame, on 2 routes, 4188 frames.

Against the finished game as it is, it parts at frame 81 of the route
`jumps1`.

Measured in PICO-8, in the step as it is and here:

- how many lines he rises, O held: 23 in the step, 45 here

The cartridge with the change is `dreadcastle_03a.p8`, in this folder.
To go back, undo the change above.
