# The map drawn at the edge

Step 02 (`chain/02-scrolling`), where it breaks: a mistake made on
purpose.

The piece of the map that the screen shows is drawn at column 0 of the
level instead of at its own column.

## What changes

In the `level` tab of the cartridge (tab 2 in the code editor of
PICO-8):

```lua
 map(cam\8,0,cam\8*8,0,17,11)
```

becomes

```lua
 map(cam\8,0,0,0,17,11)
```

## What you see

At the start nothing looks wrong. Hold Right: the houses run away to the
left at twice the speed of the camera, and the right of the screen is
left empty. When the camera has moved 136 pixels, the width of the 17
tiles that are drawn, the whole level is gone: only the sky, the haze
and the HUD are left. Back at the left edge the village is there again.

## Why

`map(c,r,x,y,w,h)` draws `w` columns of tiles from column `c` of the map
at the pixel `x` of the level; `camera(cam,...)`, just before, moves
everything `cam` pixels to the left. The piece that begins at tile
`cam\8` must be drawn at pixel `cam\8*8`, so that the camera brings it
back onto the screen. Drawn at 0, it is moved off the screen by the
camera: the position of the level is counted twice.

## How the test stops it

The test of step 02 (`tools/verify_chain.py`) plays the step and the
finished game, without what the step has not got yet, with the same
buttons, and compares them at every frame: with this change they part at
frame 4 of the route `look`.

Measured in PICO-8, in the step as it is and here:

- `cam` after 80 frames of Right: 160 in the step, 160 here: the camera
  is where it must be

The screens, as PICO-8 drew them: `02x-after-20.png`, `02x-after-80.png`
(in `variants/02-scrolling/evidence/`; the same screen of the step as it
is has `-step` in its name).

The cartridge with the mistake is `dreadcastle_02x.p8`, in this folder.
To repair it, undo the change above.
