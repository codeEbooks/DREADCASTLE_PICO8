# A slow camera

Step 02 (`chain/02-scrolling`), a guided variant.

The camera moves one pixel a frame instead of two.

## What changes

In the `main` tab of the cartridge (tab 1 in the code editor of PICO-8):

```lua
 if (btn(0)) cam-=2
 if (btn(1)) cam+=2
```

becomes

```lua
 if (btn(0)) cam-=1
 if (btn(1)) cam+=1
```

## Where

In `_update60`, the two lines that move the camera while Left or Right
is held. They are lines of this step only: from step 03 the camera
follows Oscar.

## What you see

The village goes by at half the speed: 60 pixels a second instead of
120. From one end of the level to the other it takes 15 seconds instead
of 7 and a half.

## Limits

Any whole number works. With numbers that are not whole the camera stops
on fractions of a pixel, and `cam\8` and `camera` cut them off: the
picture still scrolls. A negative number turns the buttons round.

## What depends on it

The line after them, `cam=mid(0,cam,cam_max)`, keeps the camera inside
the level whatever the speed.

## How it was proved

PICO-8 0.2.7 played, without a window and with the same buttons, this
cartridge and the finished game with the same change, without what step
02 has not got yet (`tools/make_variants.py`): the same numbers at every
frame, on 1 route, 680 frames.

Against the finished game as it is, it parts at frame 1 of the route
`look`.

Measured in PICO-8, in the step as it is and here:

- `cam` after 100 frames of Right: 200 in the step, 100 here

The cartridge with the change is `dreadcastle_02a.p8`, in this folder.
To go back, undo the change above.
