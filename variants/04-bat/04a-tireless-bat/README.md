# A tireless bat

Step 04 (`chain/04-bat`), a guided variant.

A beat of the wings costs no energy.

## What changes

In the `bat` tab of the cartridge (tab 5 in the code editor of PICO-8):

```lua
flap_cost=1    -- a beat
```

becomes

```lua
flap_cost=0    -- a beat
```

## Where

`flap_cost` is how much energy a beat of the wings takes. The bar of the
HUD is 24 when it is full, six notches of 4.

## What you see

The bar beside the wings never goes down, and the bat flies as long as O
is pressed again and again. In the step the bar is empty after 24 beats,
and at the next press he is Oscar again, in the air.

## Limits

With 0 the moths are of no use, and every roof is within reach. With 2
the bar lasts 12 beats, with 24 one beat. With more than 24 he can never
beat his wings: the first press of O turns him back.

## What depends on it

`move_bat` asks `o_energy<flap_cost` before each beat. The change itself
needs one notch, `energy_step`, whatever a beat costs.

## How it was proved

PICO-8 0.2.7 played, without a window and with the same buttons, this
cartridge and the finished game with the same change, without what step
04 has not got yet (`tools/make_variants.py`): the same numbers at every
frame, on 2 routes, 4188 frames.

Against the finished game as it is, it parts at frame 755 of the route
`jumps1`.

Measured in PICO-8, in the step as it is and here:

- presses of O, one every ten frames, before he is Oscar again (100: he
  is still a bat): 25 in the step, 100 here
- his energy then: 0 in the step, 24 here

The cartridge with the change is `dreadcastle_04a.p8`, in this folder.
To go back, undo the change above.
