# The colour scheme

Every colour the window uses. The chrome is the house scheme, the same as
Good Idea, Midi Catalogue, Starting Blocks, Midi Suggester, Midi Variator and
ScaleView: a dark cool-grey ground, a light grey for the controls raised off
it, and one yellow for whatever is switched on. A game needs more than that,
so it adds a second set - the rarity ladder and three progress colours - and
keeps every one of them off the accent's hue.

This file is kept by hand. If you change a colour in
`reascripts/DAW Battle Pass.lua` or `reascripts/bp_loot.lua`, change it here.

## The house scheme (unchanged)

| | value | what it is |
| --- | --- | --- |
| Accent | `#FFF200` | whatever is on |
| Controls | `#A9AFBA` | buttons, raised off the ground |
| Ground | `#23272E` | the window behind everything |
| Ink | `#14171C` | the text on any button |
| Sunken | `#1A1D23` | panels and cards |
| Deep | `#111419` | the track, the chart, the bars' empty part |
| Rule | `#3A404A` | separators, locked things, empty slots |
| Grab | `#585F6B` | the clock's ring when paused |
| Body text | `#DDE1E7` | |
| Dim text | `#B0B6C0` | 7.4:1 on the ground (was `#8A919C`, 4.7:1; 0018) |
| Bright | `#F2F4F7` | flashes, the level number, the keyboard's focus ring |
| Warn | `#D2483F` | the dot on a tab with something waiting |

Every grey keeps R < G < B. **Every button takes the ink**, chosen or not -
`test_ui` checks every button on every page.

**What the accent means here.** Still only "on": the chosen tab or vault
filter, the chosen title or banner, the clock's ring while the clock is
running (it turns grey when you are away), a quest ready to claim, a check-in
waiting, the "Sure?" of a two-step button, an XP Boost running (yellow stripes
on the level bar), the next tier on the track. Nothing decorative takes it.

## What a game adds

### The rarity ladder

The only other saturated colours, and they always mean a rarity: a card's
border and glow, a name in the stash, the strip down a quest or idea.

| | fill | words | |
| --- | --- | --- | --- |
| Poor | `#8A919C` | `#B0B6C0` | the old dim grey - junk looks like junk |
| Common | `#DDE1E7` | `#DDE1E7` | the body text |
| Uncommon | `#3FCF6E` | `#3FCF6E` | green |
| Rare | `#3D8EFF` | `#8FBBFF` | blue |
| Epic | `#A45CFF` | `#C9A6FF` | purple |
| Legendary | `#FF8A1C` | `#FFA45C` | orange |
| Mythic | `#FF3FA4` | `#FF92C9` | hot pink |

**Fill and words** (0018): a rarity fills a card, a glow, an icon and a strip
in `col`; it letters a name in `text`, the same hue lightened until it is 7:1
on the ground - Apple's target for small text in a dark window. The fills are
as they were. `RT(r)` in the window is the words, `RC(r)` the fill.

WoW's and Fortnite's colours up to Legendary. Fortnite's Mythic is gold, which
would sit beside the accent's yellow and read as "on"; Diablo 4's Mythics are
pink-purple, so pink it is, far enough from the warning red to tell apart.

### Progress and money

| | value | |
| --- | --- | --- |
| XP | `#3D8EFF` | the level bar: Rare's blue |
| The pass | `#FF8A1C` | the season track, hour pips, ticks on claimed tiers: Legendary's orange; in words `#FFA45C` (`PASS_TEXT`) |
| Coin | `#FFC83D`, edge `#B9862A` | coins are gold; the only gold, and only on a coin |

Reusing two rarities for progress keeps the palette to the ladder.

## Two rules worth carrying

**Keep the greys blue**, as the house scheme says.

**A colour that means something means one thing.** Yellow is "on". A rarity
colour is that rarity, except blue on the level bar and orange on the pass
track. Red is "something is waiting". Gold is a coin.

**Words are 7:1** (0018). Every opaque word on every page is at least 7:1 on
the ground, and `test_ui` checks each one it draws. The house red marks (a
dot, a broken icon) and is never used for words.

## In another theme

The values here are the first theme's, Midnight Yellow. In the other nineteen (View
→ Theme, 0019) each one is turned to the theme's as it's drawn: a grey along
the theme's ramp by its lightness, the yellow to the theme's accent, any other
colour keeping its hue. Write new colours from this page; the theme does the
rest.
