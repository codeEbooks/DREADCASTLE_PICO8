# A quicker, weaker packer

Workshop, step 02 (`workshop/02-pack-it-back`), a guided variant.

The packer looks for a copy in the last 256 bytes, not in the last
1,024.

## What changes

In the `squeeze` tab of the cartridge (tab 3 in the code editor of
PICO-8):

```lua
  for d=1,min(at,1024) do
```

becomes

```lua
  for d=1,min(at,256) do
```

## Where

For each byte `squeeze` looks back, from near to far, for the same
bytes already met: `d` is how far back it is looking. `at` is how many
bytes there are before this one, and `min(at,1024)` is how far it looks
at most.

## What you see

Z answers sooner, and the store has fewer bytes to spare: `packed.
left: 2067` after level 3 is packed back as it is, not 2127. The game
opens its levels as before.

## Limits

The nearer the packer looks, the quicker and the worse it is: with 32,
level 3 is packed in 0.6 seconds, as PICO-8 counts them, and 1,771
bytes are left. Farther than 1,024 it must not look: a pack says how
far back a copy is with ten bits, and ten bits count up to 1,024. With
2,048 the packer finds copies that the pack cannot say: Z answers
`packed. left: 2174`, more than ever, and the level comes back with
1,943 wrong bytes.

## What depends on it

`expand`, in the game, opens whatever `squeeze` packs: it does not ask
how far the packer looked. The tools of the book pack looking back
1,024 bytes, as the workshop of the step does: a game packed here is no
longer theirs byte for byte, but its levels are the same. PICO-8 packed
all its eight levels here and then played it from the title to the end,
with the buttons of a whole game: it wrote the same numbers, at every
gate, as the game that was not changed.

## How it was proved

PICO-8 0.2.7 ran this cartridge on a copy of the finished game, without
a window and then in one, and measured what is said above
(`tools/make_workshop_variants.py`).

Measured in PICO-8, in the step as it is and here:

- bytes left in the store after level 3 is packed back as it is: 2127
  in the step, 2067 here
- seconds the packing takes, as PICO-8 counts them: 6.6 in the step,
  2.4 here
- bytes left after all the eight levels are packed back: 2127 in the
  step, 1892 here

The screen, as PICO-8 drew it: `02a-menu-after-z.png` (in
`workshop/variants/evidence/`; the same screen of the step as it is has
`-step` in its name).

The cartridge with the change is `workshop_02a.p8`, in this folder,
with a copy of the finished game, `dreadcastle.p8`, for it to work on.
To go back, undo the change above.
