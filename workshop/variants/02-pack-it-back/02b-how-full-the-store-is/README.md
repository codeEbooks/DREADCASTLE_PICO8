# How full the store is

Workshop, step 02 (`workshop/02-pack-it-back`), a guided variant.

After a level is packed back, the menu says what percentage of the
store of the game is full, not how many bytes are left.

## What changes

In the `workshop` tab of the cartridge (tab 1 in the code editor of
PICO-8):

```lua
   msg="packed. left: "..left
```

becomes

```lua
   msg="packed. full: "..
    (room-left)\(room\100).."%"
```

## Where

`left` is what `close` answers: the bytes of the store that are still
free. `room` is the size of the store, 10,752 bytes. `\` divides and
drops what comes after the point: `room\100` is 107, one hundredth of
the store, and the bytes that are taken, `room-left`, divided by 107
are the percentage that is full.

## What you see

Open a level and pack it back: the menu answers `packed. full: 80%`.
Its other answers are as they were.

## Limits

The quick way, `(room-left)*100\room`, is wrong here. A number of
PICO-8 goes up to 32,767, and 8,625 times 100 is more: PICO-8 gives no
error, makes 10,532 of it, and the answer is 0. Dividing by 107 drops
what comes after the point: the answer is rounded down. When the level
does not fit, the menu says by how many bytes, as before.

## What depends on it

Only the words on the screen change. `close` and what it writes are the
same: the game packed back is the one of the step, byte for byte.

## How it was proved

PICO-8 0.2.7 ran this cartridge on a copy of the finished game, without
a window and then in one, and measured what is said above
(`tools/make_workshop_variants.py`).

Measured in PICO-8, in the step as it is and here:

- what the menu answers after level 3 is packed back as it is: `packed.
  left: 2127` in the step, `packed. full: 80%` here

The screen, as PICO-8 drew it: `02b-menu-after-z.png` (in
`workshop/variants/evidence/`; the same screen of the step as it is has
`-step` in its name).

The cartridge with the change is `workshop_02b.p8`, in this folder,
with a copy of the finished game, `dreadcastle.p8`, for it to work on.
To go back, undo the change above.
