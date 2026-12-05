# No time to blink

Step 06 (`chain/06-enemies`), where it breaks: a mistake made on
purpose.

After a touch Oscar is not safe for a second: the line that starts his
blinking is gone.

## What changes

In the `enemies` tab of the cartridge (tab 4 in the code editor of
PICO-8):

```lua
 health=max(health-hit_damage,0)
 o_safe=safe_frames
```

becomes

```lua
 health=max(health-hit_damage,0)
```

## What you see

A touch takes two notches, and then two more in the next frame, and more
whenever the enemy is still within reach: Oscar does not blink, and is
back at the door of the level after one or two meetings instead of four.

## Why

`hit_enemies` asks at every frame whether an enemy touches him. A touch
lasts many frames: the enemy is still there in the next one. `o_safe` is
the second in which the program does not ask; without it the same touch
is counted again at each frame, until he has been thrown out of its
reach.

## How the test stops it

The test of step 06 (`tools/verify_chain.py`) plays the step and the
finished game, without what the step has not got yet, with the same
buttons, and compares them at every frame: with this change they part at
frame 563 of the route `jumps1`.

Measured in PICO-8, in the step as it is and here:

- his health one frame after the first touch: 6 in the step, 4 here
- `o_safe` then, the frames in which he cannot be touched: 59 in the
  step, 0 here
- frames from the first touch to the door of the level, his health gone,
  with the same buttons: 462 in the step, 82 here

The cartridge with the mistake is `dreadcastle_06x.p8`, in this folder.
To repair it, undo the change above.
