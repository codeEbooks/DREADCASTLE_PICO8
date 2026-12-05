# Variants and breaks of the workshop

Each folder is a step of the workshop with one change, as a cartridge,
a copy of the finished game for it to work on, and a README. A guided
variant (a, b) changes one idea: PICO-8 0.2.7 ran it and measured what
the README says. A break (x) is a classic mistake: the test of the
workshop stops it. Built and proved by
`tools/make_workshop_variants.py`; the results are in `variants.json`.

| Step | Folder | Kind | What | Proved |
|---|---|---|---|---|
| 01 | `01-open-a-level/01a-toms-pictures-on-the-last-rows` | variant | Tom's pictures on the last rows | yes |
| 01 | `01-open-a-level/01b-what-is-drawn-outside-stays` | variant | What is drawn outside stays | yes |
| 01 | `01-open-a-level/01x-rows-and-tiles-the-wrong-way-round` | break | Rows and tiles the wrong way round | yes |
| 02 | `02-pack-it-back/02a-a-quicker-weaker-packer` | variant | A quicker, weaker packer | yes |
| 02 | `02-pack-it-back/02b-how-full-the-store-is` | variant | How full the store is | yes |
| 02 | `02-pack-it-back/02x-an-index-left-as-it-was` | break | An index left as it was | yes |
