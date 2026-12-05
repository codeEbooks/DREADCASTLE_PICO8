# What is drawn outside stays

Workshop, step 01 (`workshop/01-open-a-level`), a guided variant.

Opening a level no longer wipes what the cartridge holds outside the
places of the level.

## What changes

In the `workshop` tab of the cartridge (tab 1 in the code editor of
PICO-8):

```lua
 memset(store,0,room+256)
```

becomes

```lua
 --memset(store,0,room+256)
```

## Where

`memset(store,0,room+256)` writes zeros over the 10,752 bytes that
begin at `store`, and over the 256 of the flags after them: all the
room a level can take, and what lies between its places. `open` does it
before it puts the level in its four places: the tiles, their flags,
the map and Tom's pictures. With two dashes before it the line is a
comment, and PICO-8 skips it.

## What you see

Draw something in the last three rows of the sheet (sprites 208 to
255), or in rows 11 to 31 of the map, below the level; save with
Ctrl+S, run the workshop and open another level. What you drew is still
there. In the step it is gone.

## Limits

The four places of a level are as big for every level, and each opening
writes them in full: nothing of the level that was open before is left
in them, with this line or without it. Level 6 opened after level 3 is
level 6, byte for byte, in its four places. What stays is only what is
outside them.

## What depends on it

What is kept outside never reaches the game. In step 02 `close` packs
the four places of the open level and writes the sprites that are
always there: with the same change there, a level packed back as it is
leaves the game as it was, byte for byte, whatever is drawn outside.

## How it was proved

PICO-8 0.2.7 ran this cartridge on a copy of the finished game, without
a window, and measured what is said above
(`tools/make_workshop_variants.py`).

Measured in PICO-8, in the step as it is and here:

- bytes written outside the places of the level that are still there
  after a level is opened, of 7: 0 in the step, 7 here

The cartridge with the change is `workshop_01b.p8`, in this folder,
with a copy of the finished game, `dreadcastle.p8`, for it to work on.
To go back, undo the change above.
