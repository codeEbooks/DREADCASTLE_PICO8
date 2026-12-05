# The chapters of the book and the files they use

*PICO-8 Full Game in Lua - Dreadcastle PICO-8* has 21
chapters. This table says which step each chapter reads and which
experiments it does.

| Chapter | Title | Steps | Experiments |
|---|---|---|---|
| 1 | Your workshop | `chain/01-village-at-night` | - |
| 2 | The cartridge and the screen | `chain/01-village-at-night` | 01b |
| 3 | The level on screen | `chain/01-village-at-night` | 01a, 01x |
| 4 | The HUD and the camera | `chain/01-village-at-night`, `chain/02-scrolling` | 02a, 02b, 02x |
| 5 | Oscar walks | `chain/03-oscar` | 03b |
| 6 | Jumps and solid ground | `chain/03-oscar` | 03a, 03x |
| 7 | The bat | `chain/04-bat` | 04a, 04b, 04x |
| 8 | Heirlooms, the gate and the night | `chain/05-heirlooms-and-gate` | 05a, 05b, 05x |
| 9 | The enemies | `chain/06-enemies` | 06a, 06b, 06x |
| 10 | Packed levels: the wood and the mire | `chain/07-packed-levels` | 07a, 07b, 07x |
| 11 | The Count's staff and the castle | `chain/08-staff`, `chain/09-castle` | 08a, 08b, 08x, 09a, 09b, 09x |
| 12 | Tom Darkfang | `chain/10-tom` | 10x |
| 13 | The fight with Tom | `chain/10-tom` | 10a, 10b |
| 14 | The music | `chain/11-music` | 11a, 11b, 11x |
| 15 | States, title and menu | `chain/12-title-and-ends` | 12x |
| 16 | The tally, dawn and victory | `chain/12-title-and-ends` | 12a, 12b |
| 17 | Effects, jingles and the cartridge | `chain/13-complete` | 13a, 13b, 13x |
| 18 | Opening a packed level | `workshop/01-open-a-level` | 01a, 01b, 01x |
| 19 | Packing it back | `workshop/02-pack-it-back` | 02a, 02b, 02x |
| 20 | Reading and checking the game | `chain/13-complete` | - |
| 21 | Glossary and index | - | - |

The experiments of chapters 18 and 19 are the workshop's:
they have the numbers of its two steps, and their folders are in
`workshop/variants`.

## The experiments

In the book a guided variant is a "Make it yours" and a break is a
"Where it breaks". The folders of the game's experiments are in
`variants`, those of the workshop's in `workshop/variants`.

| Folder | Chapter | Kind | Title |
|---|---|---|---|
| `variants/01-village-at-night/01a-moon-on-the-left` | 3 | Make it yours | The moon on the left |
| `variants/01-village-at-night/01b-another-name` | 2 | Make it yours | Another name |
| `variants/01-village-at-night/01x-colours-of-the-day` | 3 | Where it breaks | The colours of the day |
| `variants/02-scrolling/02a-slow-camera` | 4 | Make it yours | A slow camera |
| `variants/02-scrolling/02b-half-a-village` | 4 | Make it yours | Half a village |
| `variants/02-scrolling/02x-map-at-the-edge` | 4 | Where it breaks | The map drawn at the edge |
| `variants/03-oscar/03a-higher-jump` | 6 | Make it yours | A higher jump |
| `variants/03-oscar/03b-faster-walk` | 5 | Make it yours | A faster walk |
| `variants/03-oscar/03x-one-jump-only` | 6 | Where it breaks | One jump only |
| `variants/04-bat/04a-tireless-bat` | 7 | Make it yours | A tireless bat |
| `variants/04-bat/04b-slow-descent` | 7 | Make it yours | A slow descent |
| `variants/04-bat/04x-a-beat-every-frame` | 7 | Where it breaks | A beat every frame |
| `variants/05-heirlooms-and-gate/05a-chalice-on-the-street` | 8 | Make it yours | The chalice on the street |
| `variants/05-heirlooms-and-gate/05b-night-of-one-minute` | 8 | Make it yours | A night of one minute |
| `variants/05-heirlooms-and-gate/05x-taken-again-and-again` | 8 | Where it breaks | Taken again and again |
| `variants/06-enemies/06a-watchman-at-the-start` | 9 | Make it yours | A watchman at the start |
| `variants/06-enemies/06b-hard-night` | 9 | Make it yours | A hard night |
| `variants/06-enemies/06x-no-time-to-blink` | 9 | Where it breaks | No time to blink |
| `variants/07-packed-levels/07a-begin-in-the-wood` | 10 | Make it yours | Begin in the wood |
| `variants/07-packed-levels/07b-slower-wisps` | 10 | Make it yours | Slower wisps |
| `variants/07-packed-levels/07x-copied-from-nowhere` | 10 | Where it breaks | Copied from nowhere |
| `variants/08-staff/08a-slower-blow` | 11 | Make it yours | A slower blow |
| `variants/08-staff/08b-longer-staff` | 11 | Make it yours | A longer staff |
| `variants/08-staff/08x-smoke-that-stays` | 11 | Where it breaks | Smoke that stays |
| `variants/09-castle/09a-slower-pass` | 11 | Make it yours | A slower pass |
| `variants/09-castle/09b-flying-goats` | 11 | Make it yours | Flying goats |
| `variants/09-castle/09x-a-list-one-short` | 11 | Where it breaks | A list one number short |
| `variants/10-tom/10a-four-blows` | 13 | Make it yours | Four blows for Tom |
| `variants/10-tom/10b-higher-leaps` | 13 | Make it yours | Higher leaps |
| `variants/10-tom/10x-tom-not-turned-round` | 12 | Where it breaks | Tom not turned round |
| `variants/11-music/11a-toms-theme-in-the-village` | 14 | Make it yours | Tom's theme in the village |
| `variants/11-music/11b-theme-comes-in-slowly` | 14 | Make it yours | The theme comes in slowly |
| `variants/11-music/11x-theme-begun-again-every-frame` | 14 | Where it breaks | The theme, begun again at every frame |
| `variants/12-title-and-ends/12a-other-words-at-the-end` | 16 | Make it yours | Other words at the end |
| `variants/12-title-and-ends/12b-night-worth-more` | 16 | Make it yours | A night worth more |
| `variants/12-title-and-ends/12x-a-game-that-plays-itself` | 15 | Where it breaks | A game that plays itself |
| `variants/13-complete/13a-another-sound-for-the-jump` | 17 | Make it yours | Another sound for the jump |
| `variants/13-complete/13b-shorter-jump-sound` | 17 | Make it yours | A shorter jump sound |
| `variants/13-complete/13x-an-effect-with-no-end` | 17 | Where it breaks | An effect with no end |
| `workshop/variants/01-open-a-level/01a-toms-pictures-on-the-last-rows` | 18 | Make it yours | Tom's pictures on the last rows |
| `workshop/variants/01-open-a-level/01b-what-is-drawn-outside-stays` | 18 | Make it yours | What is drawn outside stays |
| `workshop/variants/01-open-a-level/01x-rows-and-tiles-the-wrong-way-round` | 18 | Where it breaks | Rows and tiles the wrong way round |
| `workshop/variants/02-pack-it-back/02a-a-quicker-weaker-packer` | 19 | Make it yours | A quicker, weaker packer |
| `workshop/variants/02-pack-it-back/02b-how-full-the-store-is` | 19 | Make it yours | How full the store is |
| `workshop/variants/02-pack-it-back/02x-an-index-left-as-it-was` | 19 | Where it breaks | An index left as it was |
