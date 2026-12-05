# Four blows for Tom

Step 10 (`chain/10-tom`), a guided variant.

Tom Darkfang is beaten by four blows of the staff instead of eight.

## What changes

In the `tom` tab of the cartridge (tab 6 in the code editor of PICO-8):

```lua
tom_hits=8   -- blows he takes
```

becomes

```lua
tom_hits=4   -- blows he takes
```

## Where

`tom_hits` is how many blows he takes. `hits_fast`, the line after it,
is 4: with that many left, or fewer, he growls for a shorter time and
charges faster.

## What you see

The fight is half as long, and it is all of the hard half: with four
blows left Tom is in his fast mood from his first growl.

## Limits

With 1 the first blow ends the fight. To have a short fight that begins
slowly, lower `hits_fast` too: with `tom_hits` 4 and `hits_fast` 2 the
first two blows are the slow ones.

## What depends on it

`reset_tom` copies `tom_hits` into `t_hits` when the fight begins, and
every time it begins again.

## How it was proved

PICO-8 0.2.7 played, without a window and with the same buttons, this
cartridge and the finished game with the same change, without what step
10 has not got yet (`tools/make_variants.py`): the same numbers at every
frame, on 1 route, 3957 frames.

Against the finished game as it is, it parts at frame 2320 of the route
`tour8`.

Measured in PICO-8, in the step as it is and here:

- `t_hits` when the fight begins: 8 in the step, 4 here
- blows of the staff before he is beaten: 8 in the step, 4 here
- in his fast mood from the first frame of the fight: false in the step,
  true here

The cartridge with the change is `dreadcastle_10a.p8`, in this folder.
To go back, undo the change above.
