---
title: "Lesson JNOQZWVC: Ids come from Specht, not by hand"
description: "An agent restated the manifest's id forms in the companion skill and typed example ids by hand, though Specht was configured to mint them"
type: lesson
kind: process
---

# Lesson JNOQZWVC: Ids come from Specht, not by hand

**Date:** 2026-12-05
**Kind:** process

## Symptom

While setting the open-question, scenario and per-Feature claim heads, an agent added an id table to
`dandy-conventions` and a repeat of the forms to `README.md`. In the table, `POLLEN-FQXWWK`, `SCENARIO-UUWNRN`,
`QUESTION-TJQUPW` and `DHZOLGXX` came from `dotnet specht mint`, but the agent typed `KQZJXA` (decision) and
`ABCDEF` (Feature, epic) by hand and presented them as equally valid. The owner caught both before commit.

## Root cause

The agent treated documentation examples as exempt from the `AGENTS.md` rule to mint ids with
`dotnet specht mint <type>` and never by hand, and it treated the companion skill as the place to define id forms.
`.specht/manifest.json` already holds them in `ids` and `identifiers`, and Specht checks and mints from it, so a
second copy could only drift and a hand-typed id was never checked against the grammar.

## Spec delta

None. No specification exists yet.

## Skill

`dandy-conventions` § Specs: the id forms are `ids` and `identifiers` in `.specht/manifest.json`. Get every id from
`dotnet specht mint`, including one used as an example. Never restate the forms or type an id by hand.
