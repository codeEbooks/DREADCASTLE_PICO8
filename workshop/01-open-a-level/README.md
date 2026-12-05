# Workshop, step 01 - open-a-level

The workshop of Dreadcastle for PICO-8 0.2.7: step 1 of 2.

## What you see

A menu. Up and down choose one of the eight levels of the finished
game, and X opens it in this cartridge. Then, in the sprite editor, the
tiles of its place are in rows 3 to 9 of the sheet (from sprite 48) and
Tom's pictures in rows 10 to 12 (from sprite 160); at the top of the
map editor there is the level. In the cartridge of the game the same
things are packed, and its editors show them as noise. This step only
opens: what is changed here stays in this cartridge, and the game is
never written. The next step packs the level back. If `dreadcastle.p8`
is not in this folder, the menu says `no game in dreadcastle.p8` and
nothing is opened. It says the same of a cartridge that does not keep
its levels packed as the finished game does, like steps 01 to 06 of the
chain.

## What is new

- what the workshop knows of the game: where its store is, and which
  block holds what
- `fetch` and `start`: the store of the game read from its cartridge,
  with the check that the game is there, and where a block of it starts
- `tiles`: a sheet from a tile after the other to row by row
- `open`: a level opened here, and this cartridge written
- `expand`: the function of the game, as it is in its level tab
- the menu: `_init`, `_update`, `say`, `_draw`

## The buttons

- Up and down: choose a level, 1 to 8.
- X: open it here. Then Esc, twice, and the editors of PICO-8.

## The program

| Tab | Lines | New functions |
|---|---|---|
| facts | 26 | new tab |
| workshop | 153 | `fetch`, `start`, `tiles`, `open`, `_init`, `_update`, `say`, `_draw` |
| expand | 46 | `expand` |

Tokens: 450 of 8192.

## Lines that are not in the finished workshop

The next step replaces them:

- workshop: `old=0x8000`
- workshop: `aside=0xd400`
- workshop: `function tiles()`

## Run it

In PICO-8, from this folder: `load workshop.p8`, then `run`.
`dreadcastle.p8`, in this folder, is a copy of the finished game (step
13 of the chain): the workshop reads it by that name, and the game of
the chain is never touched.

Opening a level writes `workshop.p8`: the cartridges in this folder
change as they are used.
