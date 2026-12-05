# Workshop, step 02 - pack-it-back

The workshop of Dreadcastle for PICO-8 0.2.7: step 2 of 2.

## What you see

The same menu with one more line: Z packs the open level back into the
game. The screen says `packing...` for a while, then how many bytes are
left in the store of the game. If what was changed no longer fits, it
says by how many bytes it is too big, and the game is not written.
Without the game in this folder it says `no game in dreadcastle.p8`,
and writes nothing. Then load `dreadcastle.p8` and run it: the level is
the one that was changed here. This step is the whole workshop.

## What is new

- `close`: the four blocks of the open level packed again, the new
  store made, the game written
- `squeeze`: the packer. It makes the packs that `expand` opens
- `tiles` goes the other way too, from the sheet to a tile after the
  other
- the Z button in the menu

## The buttons

- Up and down: choose a level, 1 to 8.
- X: open it here. Then Esc, twice, and the editors of PICO-8.
- O (the Z key): pack the open level back into the game.

## The program

| Tab | Lines | New functions |
|---|---|---|
| facts | 26 |  |
| workshop | 246 | `close` |
| expand | 46 |  |
| squeeze | 103 | `squeeze` |

Tokens: 1038 of 8192.

## Run it

In PICO-8, from this folder: `load workshop.p8`, then `run`.
`dreadcastle.p8`, in this folder, is a copy of the finished game (step
13 of the chain): the workshop reads it by that name, and the game of
the chain is never touched.

Opening a level writes `workshop.p8`, and packing it back writes
`dreadcastle.p8`: the cartridges in this folder change as they are
used.
