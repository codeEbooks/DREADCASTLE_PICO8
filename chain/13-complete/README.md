# Step 13 - complete

Dreadcastle for PICO-8 0.2.7: step 13 of 13 of the chain of the book.

## What you see

To be heard: the fourteen sound effects. This is the finished game: the
same cartridge, byte for byte, as Dreadcastle 1.0.1.

## What is new

- `effect`, and its calls where things happen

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
| data | 462 |  |
| main | 175 |  |
| level | 254 |  |
| objects | 196 |  |
| enemies | 263 |  |
| staff | 79 |  |
| tom | 319 |  |
| oscar | 335 |  |
| bat | 196 |  |
| hud | 87 |  |
| sound | 19 | `effect` |
| states | 207 |  |

Tokens: 5585 of 8192.

## Run it

In PICO-8, from this folder: `load dreadcastle_13.p8`, then `run`.
