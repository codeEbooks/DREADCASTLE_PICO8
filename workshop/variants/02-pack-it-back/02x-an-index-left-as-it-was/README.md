# An index left as it was

Workshop, step 02 (`workshop/02-pack-it-back`), where it breaks: a
mistake made on purpose.

The new store is written with the places of its blocks as they were in
the old store.

## What changes

In the `workshop` tab of the cartridge (tab 1 in the code editor of
PICO-8):

```lua
  poke2(new+i*2,o)
```

becomes

```lua
  poke2(new+i*2,%(old+i*2))
```

## What you see

Pack a level back as it is, and nothing is wrong: the game is as it
was. Change something first, like a tile rubbed out in level 1, and the
menu still answers `packed. left:` with the right number. Then load the
game and run it. The title is broken: the castle behind it is a heap of
tiles in the wrong places, and the name of the game is in pieces.
`PRESS X`, the best score and the name of the author are as they were.
PICO-8, playing that game with the buttons that finish the game as it
was, does not get to the end of the first level.

## Why

The store begins with an index: for each block, where it starts.
`close` packs again the four blocks of the open level, and a block that
was changed is no longer as long as it was: every block after it moves.
`o` is where each block goes in the new store, and that is what the
index must say. `%(old+i*2)` is where the block was in the old store:
right as long as nothing moves, wrong from the first block that does.
The game looks for each block where the index says, and opens what it
finds there.

## How the test stops it

The test of the workshop (`tools/verify_workshop.py`) packs a changed
level back and compares the cartridge of the game with the one that the
tools of the book make with the same changes, byte for byte: with this
mistake its data is not the same. A level packed back as it is does not
show it, and the menu never does.

Measured in PICO-8, in the step as it is and here:

- what the menu answers after level 1 is packed back with one tile
  rubbed out: `packed. left: 2139` in the step, `packed. left: 2139`
  here
- wrong bytes in the cartridge of the workshop after it opens level 7
  from that game, of 12,544: 0 in the step, 5109 here
- levels that PICO-8 finishes playing that game with the buttons of a
  whole game, of 8: 8 in the step, 0 here

The screen, as PICO-8 drew it: `02x-title-of-the-game.png` (in
`workshop/variants/evidence/`; the same screen of the step as it is has
`-step` in its name).

The cartridge with the mistake is `workshop_02x.p8`, in this folder,
with a copy of the finished game, `dreadcastle.p8`, for it to work on.
To repair it, undo the change above.
