# Step 07 - packed-levels

Dreadcastle for PICO-8 0.2.7: step 7 of 13 of the chain of the book.

## What you see

Two new levels, the wild wood and the black mire, with their own tiles,
colours, mist and enemies, the brambles and the will-o'-the-wisps. They
would not fit in the cartridge as plain sprites and maps: now every
place and every map is packed in the store, and opened when a level
begins. In the sprite editor and in the map editor there are now the
packed bytes. The staff is not in the wood yet: Oscar cannot strike.
The wood can be crossed all the same, without a touch: as a bat he
flies over its creatures, and lands where none of them comes until his
energy is back.

## What is new

- the store: `read_store`, `fetch`, `expand`, `open_tiles`
- `thorns` and `flicker`: the tiles that hurt and the ones that move

## The buttons

- Left and right: Oscar walks. O (the Z key): he jumps; held longer, he
  jumps higher.
- Up and X: Oscar becomes a bat. O: a beat of the wings. Down: the bat
  dives. Down and X: Oscar again.

## The program

| Tab | Lines | New functions |
|---|---|---|
| data | 254 |  |
| main | 114 |  |
| level | 234 | `read_store`, `fetch`, `expand`, `open_tiles`, `flicker` |
| objects | 157 |  |
| enemies | 240 | `thorns` |
| oscar | 315 |  |
| bat | 191 |  |
| hud | 76 |  |

Tokens: 3622 of 8192.

## Lines that are not in the finished game

A later step replaces them:

- main: `new_game()`
- main: `draw_oscar()`
- objects: `enter(level%levels+1)`
- objects: `enter(level)`
- oscar: `if pressed(4) then`

## Run it

In PICO-8, from this folder: `load dreadcastle_07.p8`, then `run`.
