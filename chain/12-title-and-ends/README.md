# Step 12 - title-and-ends

Dreadcastle for PICO-8 0.2.7: step 12 of 13 of the chain of the book.

## What you see

The game begins from its title, with the best points of the games
played before. A level cleared, the night left is counted into points.
At dawn the game is over. Tom beaten, the game is won. Each ending has
its jingle.

## What is new

- the states tab
- the big name of the title, in the store
- `cartdata`, `dget`, `dset`: the best points stay in the memory of the
  cartridge

## The buttons

- Left and right: Oscar walks. O (the Z key): he jumps; held longer, he
  jumps higher.
- Up and X: Oscar becomes a bat. O: a beat of the wings. Down: the bat
  dives. Down and X: Oscar again.
- X: a blow of the staff, once Oscar has it.
- On the title, O or X: the game begins.

## The program

| Tab | Lines | New functions |
|---|---|---|
| data | 426 |  |
| main | 175 |  |
| level | 254 |  |
| objects | 187 |  |
| enemies | 262 |  |
| staff | 78 |  |
| tom | 316 |  |
| oscar | 333 |  |
| bat | 193 |  |
| hud | 86 |  |
| sound | 10 |  |
| states | 207 | `show_title`, `title_on`, `button`, `stop_game`, `state_turn`, `tally`, `keep_best`, `dawn_turn`, `draw_title`, `press`, `band`, `draw_words` |

Tokens: 5425 of 8192.

## Run it

In PICO-8, from this folder: `load dreadcastle_12.p8`, then `run`.
