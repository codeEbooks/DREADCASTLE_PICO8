# An effect with no end

Step 13 (`chain/13-complete`), where it breaks: a mistake made on
purpose.

An effect is played from its first note, without saying how many notes
it has.

## What changes

In the `sound` tab of the cartridge (tab 10 in the code editor of
PICO-8):

```lua
 sfx(fx[n-2],3,fx[n-1],fx[n])
```

becomes

```lua
 sfx(fx[n-2],3,fx[n-1])
```

## What you see

Nothing changes on the screen. PICO-8 is no longer told where an effect
ends, and plays the sound from the first note of the effect to its last
note: an effect that is not the last piece of its sound is followed by
the effects kept after it.

## Why

The effects are pieces of shared sounds: three numbers say which sound,
where the piece begins and how long it is. `sfx(n,channel,first)` with
no length plays from `first` to the end of the sound. The picture of the
game is right, and PICO-8 gives no error: the test sees it because it
writes down every call to `sfx`, and the fourth number is missing.

## How the test stops it

The test of step 13 (`tools/verify_chain.py`) plays the step and the
finished game, without what the step has not got yet, with the same
buttons, and compares them at every frame: with this change they part at
frame 81 of the route `jumps1`.

Measured in PICO-8, in the step as it is and here:

- what the program asks of `sfx` at a jump (sound, channel, first note,
  how many notes): s56.3.22.10 in the step, s56.3.22.[nil] here

The cartridge with the mistake is `dreadcastle_13x.p8`, in this folder.
To repair it, undo the change above.
