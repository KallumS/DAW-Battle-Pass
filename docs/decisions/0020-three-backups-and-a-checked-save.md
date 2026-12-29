# 0020 - Three backups, and every save checked before it counts

Taken 2026-12-29. Replaces how 0011 writes and backs up. Found by an outside
review.

## Context

There was one backup, and every save made the old file into it without looking
at it. After starting from the backup, the next save put the damaged file in
the good backup's place. A full disk was worse: the file opened, nothing
arrived in it, and the script called that a save. Twenty seconds later the
empty file became the backup, and both copies were gone while the window said
nothing.

## Decision

- A save is written beside the old one and **read back**; only if every byte is
  there, and it reads as progress, does it take the old one's place.
- The old save becomes `.bak` only if it is good itself.
- `.bak2` is how this session began, `.bak3` how the one before did. Three
  copies of the last minute would all hold the same mistake; these go further
  back, and need no clock.
- A save that fails says so, at once and every five minutes while it lasts, with
  the reason on the Stats page. Starting from a backup is said too.
- Something won is saved a second later, not at the next twenty.

## Consequences

- A save is read back each time. The one on disk is only parsed when it is not
  the one this session last wrote.
- If renaming never works on some disk, nothing is written over the old save
  instead, as it was before: it warns.
