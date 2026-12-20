---
title: "Decision 4ATKFV: allergens keep a permanent id and are retired, never removed"
description: "Each allergen has an id that survives every release; a shipped allergen is retired rather than removed, keeps its name and kind, may become active again under its id, and no mapping or group reaches it while retired"
type: decision
---

# Decision 4ATKFV: allergens keep a permanent id and are retired, never removed

**Date:** 2026-12-20
**Decided by:** repository owner, epic `0003` OQ-6 and `/spec` discovery for `QUESTION-QHMM28`; reactivation ruled 2026-12-20 during the delta review of `4c9ee8b`

## The call

1. Every allergen has an id that is never reused for another allergen. A rename changes only the display name; the kind never changes under one id, so a species that becomes a group is retired and added anew (C-4).
2. A shipped allergen is never removed from the list; it is retired. A later release may make it active again, under the same id only (C-5).
3. A retired allergen keeps the display name and kind it had when retired, and says it is retired. No source mapping resolves to it, so a source's name for it resolves to none and is shown under that source name (epic `0002` § Constraints); it is linked to no group or species.
4. Display names stay unique across active and retired allergens (ALG-Q1C6SK, unchanged).
5. Every allergen on the list recorded for the previous release is on the shipped list with the same id and kind, and its display name is unchanged where it is retired on either list, still retired or active again. Every name a source publishes is mapped, except a name recorded as naming a retired allergen, and the allergen that record names is retired on the shipped list.

## Why

1. A watch list refers to allergens (epic `0003` § Constraints); an id that survives a rename keeps the dog's list intact across updates, which a display name cannot.
2. A removed allergen would leave a watch-list entry pointing at nothing; a retired one can still be named and shown as no longer tracked (`0003-F1`).
3. A retired allergen is no longer tracked, so no reading may resolve to it and no group may still pull it into a match.
4. Unique names across retired allergens keep a watch list's entries telling apart by name.
5. Checking against the previous release's list catches a dropped id, a kind changed under one id, a rename made while retiring, and a retired id given to another allergen under another name. Checking each retired-name mark against the shipped list stops a stale mark keeping a reactivated allergen unmapped. An active allergen's id given to another allergen of the same kind looks like a rename, and is left to review.
6. A return under the same id restores watch lists that kept the entry, with no swap by hand (owner, 2026-12-20).

## Rejected

- Dropping a retired allergen silently from watch lists: a watched allergen disappears without the user knowing.
- A migration shipped with each release, mapping old allergens to new: every list change needs migration data and tests.
- A source's name for a retired allergen still resolving to it: a reading of an allergen no longer tracked could still be matched.
- Keeping a retired allergen's group links: a group reading could still match through an allergen no longer tracked.
- Letting an active allergen reuse a retired one's display name: two watch-list entries could read the same.
- Retirement as permanent, a return needing a new id: a watch list keeps a dead entry and the user swaps it by hand.

## Affects

C-4, C-5; ALG-LC8B2Z, ALG-7MEJVW, ALG-H2LW69, ALG-WELIZZ, ALG-NJU43L, ALG-ZYBBK7, ALG-MPAOWW, ALG-B2D5FU, ALG-OKRYNC, ALG-M1SX9X, ALG-CQR0Y8, ALG-XE4UR3, ALG-UKV1DN, ALG-QY747E, ALG-GFMLO9; ALG-Q1C6SK; ALG-TYMHUD, ALG-JBZAAS, ALG-WYNKEE and ALG-RYIQQ4 withdrawn.

## Reversal

None.
