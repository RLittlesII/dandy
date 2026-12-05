---
title: "Decision BASYVE: the allergen list ships with the app, and names match exactly"
description: "The list and its mappings ship with the app and change only with an update; a source name resolves only through that source's mapping, by exact match"
type: decision
---

# Decision BASYVE: the allergen list ships with the app, and names match exactly

**Date:** 2026-12-05
**Decided by:** repository owner, in `/spec` discovery for `0003-F3`

## The call

1. The allergen list and its mappings ship with the app, at first, and change only with an app update (C-1).
2. A source name resolves only through a mapping written for that source, and only on an exact, case-sensitive match (C-2).

## Why

1. Sending a list to the app means sending and versioning its mappings too, which is more complicated than an app update while one household uses Dandy.
2. Mappings are written per source from each source's published names, so an exact match is enough. A tolerant match could resolve a name to the wrong allergen without anyone noticing.

## Rejected

- Updating the list remotely: needs the mappings delivered and versioned alongside it.
- A user adding an allergen: the list could no longer be mapped to every source.
- Matching that ignores case and white space, or fuzzy matching: a spelling a source really uses goes into its mapping instead.
- One source's mapping applied to another source's names.

## Affects

C-1, C-2; ALG-UXTXGQ; ALG-DQFGPE.

## Reversal

None.
