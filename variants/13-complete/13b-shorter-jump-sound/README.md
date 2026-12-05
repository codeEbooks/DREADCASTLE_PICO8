# A shorter jump sound

Step 13 (`chain/13-complete`), a guided variant.

The sound of the jump is 4 notes long instead of 10.

## What changes

In the `data` tab of the cartridge (tab 0 in the code editor of PICO-8):

```lua
 56,22,10,
```

becomes

```lua
 56,22,4,
```

## Where

The first line of `fx` is the effect of the jump: its sound in the sound
editor, its first note there, and how many notes of it are played.

## What you see

Nothing changes on the screen. The sound of the jump is cut after its
first four notes.

## Limits

A sound has 32 notes, 0 to 31: first note and number of notes together
must not pass 32. Sound 56 holds another effect in its notes 0 to 21: a
first note under 22 plays a piece of that one.

## What depends on it

Each effect is a piece of a sound shared with others: the cartridge has
64 sounds, and the music takes most of them.

## How it was proved

PICO-8 0.2.7 played, without a window and with the same buttons, this
cartridge and the finished game with the same change, without what step
13 has not got yet (`tools/make_variants.py`): the same numbers at every
frame, on 2 routes, 4188 frames.

Against the finished game as it is, it parts at frame 81 of the route
`jumps1`.

Measured in PICO-8, in the step as it is and here:

- what the program asks of `sfx` at a jump (sound, channel, first note,
  how many notes): s56.3.22.10 in the step, s56.3.22.4 here

The cartridge with the change is `dreadcastle_13b.p8`, in this folder.
To go back, undo the change above.
