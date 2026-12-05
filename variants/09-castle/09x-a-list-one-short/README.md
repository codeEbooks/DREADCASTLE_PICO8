# A list one number short

Step 09 (`chain/09-castle`), where it breaks: a mistake made on purpose.

`tiles_of`, the list that says where the tiles of each level are kept,
has seven numbers for eight levels.

## What changes

In the `data` tab of the cartridge (tab 0 in the code editor of PICO-8):

```lua
 0,0,2,2,4,4,6,6
```

becomes

```lua
 0,0,2,2,4,4,6
```

## What you see

Seven levels are as they should be. When the eighth must open, at the
seventh gate, its card does not come: PICO-8 stops and writes a runtime
error, with the line of the program where it stopped.

## Why

`tiles_of[n]` is the number of the block of the store that holds the
tiles of level `n`. The list ends at its seventh number: `tiles_of[8]`
is `nil`, nothing at all, and PICO-8 does not complain when a list is
read past its end. `fetch` looks in `starts` for the block with that
number, finds `nil` again, and adds it to the address of the store: only
there PICO-8 stops, because it cannot do arithmetic on nothing. The
error names the line that tripped, in another tab, not the list that is
one number short.

## How the test stops it

The test of step 09 (`tools/verify_chain.py`) plays the step and the
finished game, without what the step has not got yet, with the same
buttons, and compares them at every frame: with this change they part at
frame 1 of the route `tour8`.

Measured in PICO-8, in the step as it is and here:

- the level open after the card of the seventh: 7 in the step, 7 here
- after the card of the eighth: 8 in the step; here PICO-8 stops before

What PICO-8 writes when it stops:

```
runtime error line 55 tab 2
reload(0x8000,store+starts[n],
attempt to perform arithmetic on field '?' (a nil value)
in fetch line 55 (tab 2)
```

The cartridge with the mistake is `dreadcastle_09x.p8`, in this folder.
To repair it, undo the change above.
