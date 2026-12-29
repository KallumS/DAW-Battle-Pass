# 0021 - Quests that can be done, and mean what they say

Taken 2026-12-29. Found by an outside review.

## Decision

- **A weekly quest fits what is left of the week.** Started on a Sunday, it asked
  for eight to fifteen daily quests when there were three. Every weekly target
  is now cut in proportion to the days left (never under two of anything), and
  the ones that count days or dailies never ask for more than remain, rerolls
  included. The rewards are not cut: it happens in your first week, or after
  time away, and a welcome is no bad thing. A quest that becomes impossible
  because days went by is not replaced - that is what a weekly quest is.
- **"On 2 tracks" is two tracks.** The watcher passes the track's GUID along, and
  a quest counts each track once.
- **A set's bonus crate comes however it is claimed**, by hand or when the clock
  turns: one function gives it.
- **4am is 4am by the clock on the wall.** Days were found by taking four hours
  of seconds away, which is wrong on the two days a year the clocks change; and
  the Monday after they went back, the week turned an hour early, twice. Days
  are worked out on the calendar now, at noon. Changes how 0014 is done, not
  what it says.
- **Notes are counted when written.** Undoing a deletion counted them all again.
  Each item's notes are remembered by `MIDI_GetHash`, so going back to what it
  had before is nothing new; and never more than the project gained, so
  splitting and gluing count nothing.
- **Another file in the same tab is another project.** The file's name is
  compared as well as REAPER's handle for the project. Whether REAPER really
  keeps the handle was not checked; this is right either way.

## Consequences

- `tests/test_clocks.lua` needs the UK's time zone, which Lua can't set;
  `tools/test.sh` does.
- Markers are still counted by number, so deleting one and undoing it counts
  one again: 3 XP, left alone.
