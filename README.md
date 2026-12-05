# Dreadcastle for PICO-8

The cartridges of the book *PICO-8 Full Game in Lua - Dreadcastle
PICO-8* (PICO-8 Game Manual Series, Volume 1, CODE & BOOKS), by
Eric A. Norton, Jorah Sallow and Mikkel Kristensen.

Dreadcastle is a platform game in eight levels. Oscar, a small vampire
who is still learning to fly, has one night to get back to his castle,
where Tom Darkfang is waiting. The book builds the game in thirteen
steps, from one still screen to the finished game, and then a second
cartridge, the workshop, that opens the levels of the game in the
editors of PICO-8 and packs them back. Each step is a cartridge that
runs.

## What is here

| Folder or file | What it holds |
|---|---|
| `chain` | the 13 steps of the game, each in its folder: a cartridge and a README |
| `variants` | the 39 experiments of the game: a folder for each step and, inside, one for each experiment, with its cartridge and its README; the pictures that the READMEs name are in the `evidence` folder of each step |
| `workshop` | the 2 steps of the workshop, each with `workshop.p8` and a copy of the finished game, `dreadcastle.p8`; its 6 experiments are in `workshop/variants` |
| `CHAPTERS.md` | which chapter of the book uses which step and which experiment |
| `SHA256SUMS.txt`, `verify.py` | to check that the files are the ones of the book |
| `LICENSE` | the licence of these files |

## What you need

PICO-8, version 0.2.7: the book was written with it. PICO-8 is made and
sold by Lexaloffle Games, at `www.lexaloffle.com/pico-8.php`; it is not
in this package. Chapter 1 of the book goes through installing it and
running the first step.

## How to use it

1. In PICO-8 type `folder` and press Enter: the folder of the
   cartridges opens.
2. Copy the three folders `chain`, `variants` and `workshop` into it.
3. Go back to PICO-8 and type, with Enter after each line:

       cd chain
       cd 01-village-at-night
       load dreadcastle_01.p8
       run

Before you change a cartridge, save a copy of it under a name of your
own (`save mycopy`): from then on Ctrl+S saves your copy, and the step
stays as it is. If you wrote over a step, take it again from this
package.

## The steps of the game

| Step | Folder | Chapters | Tokens |
|---|---|---|---|
| 01 | `chain/01-village-at-night` | 1, 2, 3, 4 | 449 |
| 02 | `chain/02-scrolling` | 4 | 475 |
| 03 | `chain/03-oscar` | 5, 6 | 1,122 |
| 04 | `chain/04-bat` | 7 | 1,784 |
| 05 | `chain/05-heirlooms-and-gate` | 8 | 2,352 |
| 06 | `chain/06-enemies` | 9 | 3,200 |
| 07 | `chain/07-packed-levels` | 10 | 3,622 |
| 08 | `chain/08-staff` | 11 | 3,996 |
| 09 | `chain/09-castle` | 11 | 4,075 |
| 10 | `chain/10-tom` | 12, 13 | 4,868 |
| 11 | `chain/11-music` | 14 | 4,895 |
| 12 | `chain/12-title-and-ends` | 15, 16 | 5,425 |
| 13 | `chain/13-complete` | 17, 20 | 5,585 |

The tokens are the ones PICO-8 counts for the program of the step
(`info` says them), of the 8192 that a cartridge may have.

## The workshop

| Step | Folder | Chapter | Tokens |
|---|---|---|---|
| 01 | `workshop/01-open-a-level` | 18 | 450 |
| 02 | `workshop/02-pack-it-back` | 19 | 1,038 |

The cartridges in these two folders change as they are used: opening a
level writes `workshop.p8`, and packing it back writes `dreadcastle.p8`,
the copy of the finished game that is beside it. The game of `chain` is
never touched. To have them as they were, take them again from this
package.

## The experiments

Each step has three: two guided variants (a, b), one idea changed in
one place, and one break (x), a classic mistake made on purpose. Each
is in the book, and here as a cartridge with a README. The README of a
variant says what changes, where, what you see, its limits, what
depends on it and how it was proved; the README of a break says what
changes, what you see, why, and how the test stops it. `CHAPTERS.md`
lists them with their chapters.

## Checking the files

`SHA256SUMS.txt` has the SHA-256 of every file of the package. If you
have Python 3, version 3.8 or later:

    python verify.py

It checks every file against that list, that each copy of the finished
game is step 13 byte for byte, and that each experiment is its
step with its one change and nothing else. Its last line is `PASS` or
`FAIL`. It needs no other program, and nothing in the book needs
Python.

## How the cartridges were made and proved

Every cartridge was written by a program, from the sources of the game
and of the workshop, never by hand. Each step of the game was played in
PICO-8 0.2.7, the Linux version, without a window, beside the finished
game without what the step has not got yet: the same buttons, the same
numbers at every frame. The workshop was run in the same PICO-8 on the
finished game: a level opened and packed back unchanged gives the game
again, byte for byte. Each experiment was proved as its README says.

The READMEs, and the first lines of each cartridge of the game, name the
programs and the files that did this (`tools/...`, `game/assets`,
`workshop/src`). They say how each file came to be; they are not in
this package.

## What is not here

- PICO-8 itself.
- The book.
- The cartridge of the finished game that is published as a picture (a
  `.p8.png` file): the program of step 13 without its comments.
- The programs and the sources named above.

## Licence

The files of this package are under the MIT licence: see `LICENSE`. The
book is not part of the package, and that licence does not cover it.

PICO-8 is a product of Lexaloffle Games. This package is not made or
endorsed by Lexaloffle.
