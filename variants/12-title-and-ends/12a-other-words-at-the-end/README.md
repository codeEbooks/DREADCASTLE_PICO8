# Other words at the end

Step 12 (`chain/12-title-and-ends`), a guided variant.

When Tom is beaten the first line on the screen is another.

## What changes

In the `states` tab of the cartridge (tab 11 in the code editor of
PICO-8):

```lua
tom darkfang has fled!
```

becomes

```lua
the wolf is gone for good!
```

## Where

`won` is the three lines written when the game is won, between `[[` and
`]]`: a text of more lines, cut into its lines by `split`.

## What you see

After the fight, in the band across the throne room, `the wolf is gone
for good!` over the other two lines.

## Limits

A line is centred by its length: 32 letters are as wide as the screen,
and a longer line begins before the left edge. `draw_words` writes three
lines: a fourth would not be written.

## What depends on it

`draw_words` writes `won[1]` in one colour and the other two in another.

## How it was proved

PICO-8 0.2.7 played, without a window and with the same buttons, this
cartridge and the finished game with the same change, without what step
12 has not got yet (`tools/make_variants.py`): the same numbers at every
frame, on 1 route, 5836 frames.

Against the finished game as it is, it parts at frame 3960 of the route
`end8`.

Measured in PICO-8, in the step as it is and here:

- the first line of the end, `won[1]`: "tom darkfang has fled!" in the
  step, "the wolf is gone for good!" here

The screen, as PICO-8 drew it: `12a-the-end.png` (in `variants/12-title-
and-ends/evidence/`; the same screen of the step as it is has `-step` in
its name).

The cartridge with the change is `dreadcastle_12a.p8`, in this folder.
To go back, undo the change above.
