# Slower wisps

Step 07 (`chain/07-packed-levels`), a guided variant.

The will-o'-the-wisps of the mire change their picture every ten frames
instead of every five.

## What changes

In the `level` tab of the cartridge (tab 2 in the code editor of
PICO-8):

```lua
    (tick\5+c+c\2)%4)
```

becomes

```lua
    (tick\10+c+c\2)%4)
```

## Where

In `flicker`, which at every frame gives each tile that flickers one of
its four pictures. `tick` counts the frames from 0 to 19 and begins
again: `tick\5` is 0, 1, 2, 3, a new picture every five frames.

## What you see

In the mire, level 4, the flames dance at half the speed. `tick\10` is
only 0 or 1: each flame shows two of its four pictures, one after the
other.

## Limits

`tick\20` is always 0: the flames stand still, each column with a
picture of its own. `tick\1` changes them at every frame, too fast to
see. To show all four pictures more slowly `tick` itself must count
further than 19.

## What depends on it

`tick` also beats the wings of the moths (step 04). The flames hurt
whatever picture they show.

## How it was proved

PICO-8 0.2.7 played, without a window and with the same buttons, this
cartridge and the finished game with the same change, without what step
07 has not got yet (`tools/make_variants.py`): the same numbers at every
frame, on 2 routes, 3672 frames.

Against the finished game as it is, it parts at frame 30 of the route
`thorns4`.

Measured in PICO-8, in the step as it is and here:

- how many times a will-o'-the-wisp of the mire (column 66 of the map)
  changes its picture in 40 frames: 8 in the step, 4 here

The cartridge with the change is `dreadcastle_07b.p8`, in this folder.
To go back, undo the change above.
