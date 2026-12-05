# Higher leaps

Step 10 (`chain/10-tom`), a guided variant.

Tom leaves the floor at 3.25 pixels a frame instead of 2.5.

## What changes

In the `tom` tab of the cartridge (tab 6 in the code editor of PICO-8):

```lua
leap_up=0x2.8
```

becomes

```lua
leap_up=0x3.4
```

## Where

`leap_up` is his speed up when a leap begins, in pixels a frame;
`leap_pull`, the line after it, is what pulls him down at every frame.

## What you see

His leaps go 39 lines up instead of 23 and last longer: there is more
room and more time to walk under him, and he comes down later.

## Limits

The height grows with the square of the speed. The way of the game
through the fight is made for the leap of the step: with another leap
the same buttons do not beat him.

## What depends on it

Only the speed up changes: `leap_pull` and the numbers of the way across
a leap stay as they are.

## How it was proved

PICO-8 0.2.7 played, without a window and with the same buttons, this
cartridge and the finished game with the same change, without what step
10 has not got yet (`tools/make_variants.py`): the same numbers at every
frame, on 1 route, 3957 frames.

Against the finished game as it is, it parts at frame 2487 of the route
`tour8`.

Measured in PICO-8, in the step as it is and here:

- the highest line of his feet in a leap (the floor is line 72): 49 in
  the step, 33 here

The cartridge with the change is `dreadcastle_10b.p8`, in this folder.
To go back, undo the change above.
