# Variants and breaks of the chain

Each folder is a step of `chain/` with one change, as a cartridge and a
README. A guided variant (a, b) changes one idea: PICO-8 0.2.7 played it
and the finished game with the same change, frame by frame, and measured
what the README says. A break (x) is a classic mistake: the test of its
step stops it. Built and proved by `tools/make_variants.py`; the list is
`tools/variants.py`, the results `variants.json`.

| Step | Folder | Kind | What | Proved |
|---|---|---|---|---|
| 01 | `01-village-at-night/01a-moon-on-the-left` | variant | The moon on the left | yes |
| 01 | `01-village-at-night/01b-another-name` | variant | Another name | yes |
| 01 | `01-village-at-night/01x-colours-of-the-day` | break | The colours of the day | yes |
| 02 | `02-scrolling/02a-slow-camera` | variant | A slow camera | yes |
| 02 | `02-scrolling/02b-half-a-village` | variant | Half a village | yes |
| 02 | `02-scrolling/02x-map-at-the-edge` | break | The map drawn at the edge | yes |
| 03 | `03-oscar/03a-higher-jump` | variant | A higher jump | yes |
| 03 | `03-oscar/03b-faster-walk` | variant | A faster walk | yes |
| 03 | `03-oscar/03x-one-jump-only` | break | One jump only | yes |
| 04 | `04-bat/04a-tireless-bat` | variant | A tireless bat | yes |
| 04 | `04-bat/04b-slow-descent` | variant | A slow descent | yes |
| 04 | `04-bat/04x-a-beat-every-frame` | break | A beat every frame | yes |
| 05 | `05-heirlooms-and-gate/05a-chalice-on-the-street` | variant | The chalice on the street | yes |
| 05 | `05-heirlooms-and-gate/05b-night-of-one-minute` | variant | A night of one minute | yes |
| 05 | `05-heirlooms-and-gate/05x-taken-again-and-again` | break | Taken again and again | yes |
| 06 | `06-enemies/06a-watchman-at-the-start` | variant | A watchman at the start | yes |
| 06 | `06-enemies/06b-hard-night` | variant | A hard night | yes |
| 06 | `06-enemies/06x-no-time-to-blink` | break | No time to blink | yes |
| 07 | `07-packed-levels/07a-begin-in-the-wood` | variant | Begin in the wood | yes |
| 07 | `07-packed-levels/07b-slower-wisps` | variant | Slower wisps | yes |
| 07 | `07-packed-levels/07x-copied-from-nowhere` | break | Copied from nowhere | yes |
| 08 | `08-staff/08a-slower-blow` | variant | A slower blow | yes |
| 08 | `08-staff/08b-longer-staff` | variant | A longer staff | yes |
| 08 | `08-staff/08x-smoke-that-stays` | break | Smoke that stays | yes |
| 09 | `09-castle/09a-slower-pass` | variant | A slower pass | yes |
| 09 | `09-castle/09b-flying-goats` | variant | Flying goats | yes |
| 09 | `09-castle/09x-a-list-one-short` | break | A list one number short | yes |
| 10 | `10-tom/10a-four-blows` | variant | Four blows for Tom | yes |
| 10 | `10-tom/10b-higher-leaps` | variant | Higher leaps | yes |
| 10 | `10-tom/10x-tom-not-turned-round` | break | Tom not turned round | yes |
| 11 | `11-music/11a-toms-theme-in-the-village` | variant | Tom's theme in the village | yes |
| 11 | `11-music/11b-theme-comes-in-slowly` | variant | The theme comes in slowly | yes |
| 11 | `11-music/11x-theme-begun-again-every-frame` | break | The theme, begun again at every frame | yes |
| 12 | `12-title-and-ends/12a-other-words-at-the-end` | variant | Other words at the end | yes |
| 12 | `12-title-and-ends/12b-night-worth-more` | variant | A night worth more | yes |
| 12 | `12-title-and-ends/12x-a-game-that-plays-itself` | break | A game that plays itself | yes |
| 13 | `13-complete/13a-another-sound-for-the-jump` | variant | Another sound for the jump | yes |
| 13 | `13-complete/13b-shorter-jump-sound` | variant | A shorter jump sound | yes |
| 13 | `13-complete/13x-an-effect-with-no-end` | break | An effect with no end | yes |
