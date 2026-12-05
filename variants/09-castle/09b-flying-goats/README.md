# Flying goats

Step 09 (`chain/09-castle`), a guided variant.

The goats of the mountain move as the eagles do: on a wave, six lines up
and six lines down.

## What changes

In the `data` tab of the cartridge (tab 0 in the code editor of PICO-8):

```lua
goat,patrol,48,1,7,7,1
```

becomes

```lua
goat,flyer,48,1,7,7,1
```

## Where

`breeds` has a line for each kind of enemy: its name, how it moves
(`patrol`, `flyer` or `jumper`), its first sprite, how many sprites tall
it is, and the box of its touch.

## What you see

In the fifth and in the sixth level the goats float up and down along
their paths, at the speed of who flies, and no longer turn round when
Oscar is behind them. Their picture is the same.

## Limits

The program asks for the three words by name: with any other word a goat
goes at the speed of who flies, straight along its line, without the
wave.

## What depends on it

The lists of the levels name each enemy by its kind: all the goats
change together.

## How it was proved

PICO-8 0.2.7 played, without a window and with the same buttons, this
cartridge and the finished game with the same change, without what step
09 has not got yet (`tools/make_variants.py`): the same numbers at every
frame, on 2 routes, 4612 frames.

Against the finished game as it is, it parts at frame 1 of the route
`jumps5`.

Measured in PICO-8, in the step as it is and here:

- the highest line of the feet of the first goat of the crags in 90
  frames: 56 in the step, 50 here
- the lowest: 56 in the step, 62 here

The screen, as PICO-8 drew it: `09b-crags.png` (in
`variants/09-castle/evidence/`; the same screen of the step as it is has
`-step` in its name).

The cartridge with the change is `dreadcastle_09b.p8`, in this folder.
To go back, undo the change above.
