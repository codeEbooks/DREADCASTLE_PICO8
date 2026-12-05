# Step 06 - enemies

Dreadcastle for PICO-8 0.2.7: step 6 of 13 of the chain of the book.

## What you see

The watchman, the crow and the cat. A touch costs health and throws
Oscar back; he blinks, safe for a second. With no health left the level
begins again.

## What is new

- the enemies tab: who patrols, who flies, who jumps
- the kinds of enemies and the pace of each level, in the data
- health, the blinking, the stun

## The buttons

- Left and right: Oscar walks. O (the Z key): he jumps; held longer, he
  jumps higher.
- Up and X: Oscar becomes a bat. O: a beat of the wings. Down: the bat
  dives. Down and X: Oscar again.

## The program

| Tab | Lines | New functions |
|---|---|---|
| data | 165 |  |
| main | 106 |  |
| level | 97 |  |
| objects | 157 |  |
| enemies | 217 | `read_breeds`, `place`, `reset_enemies`, `move_enemies`, `walk`, `hop`, `hit_enemies`, `hurt`, `draw_enemies` |
| oscar | 315 |  |
| bat | 191 |  |
| hud | 76 |  |

Tokens: 3200 of 8192.

## Lines that are not in the finished game

A later step replaces them:

- main: `new_game()`
- main: `draw_oscar()`
- level: `reload(map_at,map_at+`
- level: `(n-1)*map_size,map_size)`
- objects: `enter(level%levels+1)`
- objects: `enter(level)`
- oscar: `if pressed(4) then`

## Run it

In PICO-8, from this folder: `load dreadcastle_06.p8`, then `run`.
