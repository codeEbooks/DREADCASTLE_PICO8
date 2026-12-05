# The theme, begun again at every frame

Step 11 (`chain/11-music`), where it breaks: a mistake made on purpose.

The call that begins the theme is in the function that runs at every
frame.

## What changes

In the `main` tab of the cartridge (tab 1 in the code editor of PICO-8):

```lua
function _update60()
```

becomes

```lua
function _update60()
 start_music()
```

## What you see

Nothing changes on the screen. The program asks for the theme sixty
times a second, and each time it begins again from its first note: of
the theme only its first sixtieth of a second is ever played, over and
over.

## Why

`_update60` runs sixty times a second, and `music` does not ask whether
the music is already playing: it begins it. What must happen once
belongs where things happen once: in `enter`, when a level opens.
Nothing is wrong for PICO-8, which does what it is told; only the calls
that the test counts show it.

## How the test stops it

The test of step 11 (`tools/verify_chain.py`) plays the step and the
finished game, without what the step has not got yet, with the same
buttons, and compares them at every frame: with this change they part at
frame 1 of the route `tour1`.

Measured in PICO-8, in the step as it is and here:

- how many times the program asks `music` to begin the theme in the
  first two seconds of a game: 1 in the step, 121 here

The cartridge with the mistake is `dreadcastle_11x.p8`, in this folder.
To repair it, undo the change above.
