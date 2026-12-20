---
title: "Decision 4ATKFV: allergens keep a permanent id and are retired, never removed"
description: "Each allergen has an id that survives every release; a shipped allergen is retired rather than removed, keeps its name and kind, and no mapping or group reaches it"
type: decision
---

# Decision 4ATKFV: allergens keep a permanent id and are retired, never removed

**Date:** 2026-12-20
**Decided by:** repository owner, epic `0003` OQ-6 and `/spec` discovery for `QUESTION-QHMM28`

## The call

1. Every allergen has an id that is never reused for another allergen. A rename changes only the display name; the kind never changes under one id, so a species that becomes a group is retired and added anew (C-4).
2. A shipped allergen is never removed from the list; it is retired (C-1).
3. A retired allergen keeps its display name and kind and says it is retired. No source mapping resolves to it, and it is linked to no group or species.
4. Display names stay unique across active and retired allergens (ALG-Q1C6SK, unchanged).
5. Every allergen on the list recorded for the previous release is on the shipped list with the same id and kind.

## Why

1. A watch list refers to allergens (epic `0003` § Constraints); an id that survives a rename keeps the dog's list intact across updates, which a display name cannot.
2. A removed allergen would leave a watch-list entry pointing at nothing; a retired one can still be named and shown as no longer tracked (`0003-F1`).
3. A retired allergen is no longer tracked, so no reading may resolve to it and no group may still pull it into a match.
4. Unique names across retired allergens keep a watch list's entries telling apart by name.
5. Checking against the previous release's list is the only way a test can catch an id that was dropped or reused.

## Rejected

- Dropping a retired allergen silently from watch lists: a watched allergen disappears without the user knowing.
- A migration shipped with each release, mapping old allergens to new: every list change needs migration data and tests.
- Keeping a retired allergen's group links: a group reading could still match through an allergen no longer tracked.
- Letting an active allergen reuse a retired one's display name: two watch-list entries could read the same.

## Affects

C-1, C-4; ALG-LC8B2Z, ALG-7MEJVW, ALG-H2LW69, ALG-WELIZZ, ALG-NJU43L, ALG-ZYBBK7, ALG-MPAOWW; ALG-Q1C6SK.

## Reversal

None.
