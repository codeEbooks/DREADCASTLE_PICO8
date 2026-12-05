# The colours of the day

Step 01 (`chain/01-village-at-night`), where it breaks: a mistake made
on purpose.

`pal` is called without its third number, the 1 that says "the colours
of the screen".

## What changes

In the `level` tab of the cartridge (tab 2 in the code editor of
PICO-8):

```lua
  pal(s[i],s[i+1],1)
```

becomes

```lua
  pal(s[i],s[i+1])
```

## What you see

The night is gone. The sky is the plain dark blue of colour 1 and the
roofs and the heart of the HUD are the bright red of colour 8, as in the
sprite editor; everything that was green is dark purple.

## Why

`pal(a,b,1)` changes the screen palette: wherever colour `a` is, the
screen shows colour `b`, and `b` may be one of the sixteen extra
colours, 128 to 143. Without the 1, `pal(a,b)` changes the draw palette
instead: from now on what is drawn with `a` is drawn with `b`, and a
draw colour is a number from 0 to 15, so of 129, 136 and 130 only the
last four bits are kept: 1, 8 and 2. Colour 1 and colour 8 stay as they
are, and green, colour 3, is drawn as colour 2.

## How the test stops it

The test of step 01 (`tools/verify_chain.py`) plays the step and the
finished game, without what the step has not got yet, with the same
buttons, and compares them at every frame: with this change they part at
frame 1 of the route `still`.

Measured in PICO-8, in the step as it is and here:

- the colour shown where the program draws colour 1 (`@0x5f11`): 129 in
  the step, 1 here
- the colour drawn where the program asks for colour 3 (`@0x5f03`): 3 in
  the step, 2 here

The screen, as PICO-8 drew it: `01x-village.png` (in
`variants/01-village-at-night/evidence/`; the same screen of the step as
it is has `-step` in its name).

The cartridge with the mistake is `dreadcastle_01x.p8`, in this folder.
To repair it, undo the change above.
