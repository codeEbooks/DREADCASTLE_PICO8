# Begin in the wood

Step 07 (`chain/07-packed-levels`), a guided variant.

A new game begins in the third level, the wild wood, instead of in the
village.

## What changes

In the `data` tab of the cartridge (tab 0 in the code editor of PICO-8):

```lua
first=1
```

becomes

```lua
first=3
```

## Where

`first` is the level in which a new game begins: `new_game` calls
`enter(first)`.

## What you see

After the card, `level 3`, `the wild wood`: its tiles, its colours, its
enemies. The gates go on from there: the mire, then, in this step, the
village.

## Limits

A number from 1 to `levels`, which is 4 in this step and 8 from step 09.
With a number that has no level PICO-8 stops with an error when the
level opens, as in experiment 09x.

## What depends on it

From step 08 the staff is in the wood: a game that begins after level 3
begins without it.

## How it was proved

PICO-8 0.2.7 played, without a window and with the same buttons, this
cartridge and the finished game with the same change, without what step
07 has not got yet (`tools/make_variants.py`): the same numbers at every
frame, on 1 route, 1652 frames.

Against the finished game as it is, it parts at frame 1 of the route
`start`.

Measured in PICO-8, in the step as it is and here:

- the level that opens when a game begins: 1 in the step, 3 here
- its name: "village of mortals" in the step, "the wild wood" here

The cartridge with the change is `dreadcastle_07a.p8`, in this folder.
To go back, undo the change above.
