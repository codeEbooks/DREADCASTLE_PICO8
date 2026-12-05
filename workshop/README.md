# The workshop of Dreadcastle

Dreadcastle keeps the drawings of its places, the maps of its levels
and Tom's pictures packed in its cartridge: its sprite editor and its
map editor show them as noise. The workshop is a cartridge for PICO-8
0.2.7 that opens a level in the editors of PICO-8, where it can be
changed, and packs it back into the game. It is written in Lua, as the
game is, and the book explains every line of it.

It works on the finished game: step 13 of the chain. Each folder here
has the cartridge of a step, `workshop.p8`, and a copy of the finished
game for it to work on, `dreadcastle.p8`.

| Step | Folder | What it does | Tokens |
|---|---|---|---|
| 01 | `01-open-a-level` | opens a level in the editors of PICO-8 | 450 |
| 02 | `02-pack-it-back` | packs it back into the game: the whole workshop | 1038 |

Built by `tools/make_workshop.py` from `workshop/src/`.
