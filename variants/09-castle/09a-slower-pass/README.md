# A slower pass

Step 09 (`chain/09-castle`), a guided variant.

In the sixth level, the frozen pass, who walks and who flies go at half
their speed.

## What changes

In the `data` tab of the cartridge (tab 0 in the code editor of PICO-8):

```lua
 {0x0.8c,0x0.a0,31,72,64},
```

becomes

```lua
 {0x0.46,0x0.5,31,72,64},
```

## Where

`pace` has a line for each level: the speed of who walks, the speed of
who flies, how many frames who jumps waits, from how near it jumps, how
far who walks sees behind it. This is the sixth line.

## What you see

In the frozen pass who walks and who flies moves at half the speed; who
jumps is as before. The other levels do not change.

## Limits

A speed of 0 leaves them where they begin. The speeds grow from the
first level to the last: a line much faster than the one after it makes
that level the hardest of the two.

## What depends on it

`move_enemies` reads the line of the level that is open; the fifth
level, on the same mountain, has a line of its own.

## How it was proved

PICO-8 0.2.7 played, without a window and with the same buttons, this
cartridge and the finished game with the same change, without what step
09 has not got yet (`tools/make_variants.py`): the same numbers at every
frame, on 2 routes, 4838 frames.

Against the finished game as it is, it parts at frame 1 of the route
`jumps6`.

Measured in PICO-8, in the step as it is and here:

- pixels a goat of the frozen pass walks in 8 frames: 4.375 in the step,
  2.1875 here

The cartridge with the change is `dreadcastle_09a.p8`, in this folder.
To go back, undo the change above.
