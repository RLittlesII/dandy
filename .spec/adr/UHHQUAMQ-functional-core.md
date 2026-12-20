---
title: "ADR-UHHQUAMQ: Functional core, effects at the edges"
description: "Read as a style carried by Dartz: domain decisions are pure functions over immutable values, effects live in data sources, time is injected and state changes are explicit"
type: adr
---

# ADR-UHHQUAMQ: Functional core, effects at the edges

## Status

accepted

## Context

- Owner, 2026-12-20, item `0017`: Functional is a firm requirement, listed beside Dartz; no alternative is compared. Neither the item nor `EPISODES.md` names a package.
- Owner, 2026-12-20, item `0017`: confirmed reading 1, a functional style carried by Dartz, with no extra package.
- pub.dev, checked 2026-12-20: [`functional`](https://pub.dev/packages/functional) 0.9.5, published 2020-06-30, no verified publisher, Dart SDK `>=2.7.0 <3.0.0`, licence unknown to pub.dev, 30/160 pub points, tagged Dart 3 incompatible. Its SDK lower bound predates null safety, so Dart 3 cannot resolve it.
- `0003` candidate B: a match is a function of one profile and one set of conditions, nothing else.
- `0002` OQ-16: the worst reading across sources decides "high"; `0002` OQ-17: a Dandy day runs from one morning time to the next in the device's current time zone.
- `test-from-scenarios`: an injected clock and no network.

## Decision drivers

1. Matching, thresholds and day boundaries are decided from their inputs alone, testable with synthetic data.
2. Time is an input, so a Dandy-day rule can be tested at any instant and zone.
3. Effects are replaceable in tests (ADR-WGIGIEVF driver 2).

## Considered options

Readings of "Functional":

1. A functional-programming style carried by Dartz (ADR-UNGWXGBF) and Dart's own immutability and sealed types, with no further package. Assumed here.
2. The pub.dev package `functional`: cannot resolve under Dart 3 (Context); the requirement cannot be met as that package.
3. Another package: none named.

## Decision

On reading 1, confirmed by the owner:

- Domain decisions are pure functions over immutable values.
- Effects (network, storage, platform, clock) happen only in data sources behind contracts.
- Time enters through an injected clock; `domain/` never reads `DateTime.now()`.
- State changes are explicit transitions between `sealed` states.
- Expected failure and absence are values (ADR-UNGWXGBF).
- Asynchrony is Dart `Future` and `Stream`; Dartz `Task` and `IO` are not used.

## Consequences

- Matching, thresholds and Dandy-day rules test as plain functions.
- Cost: more value types and mapping between layers.

**Open.** Does "Functional" mean reading 1, or a package? If a package, which: `functional` itself cannot resolve under Dart 3. Blocks only this ADR's acceptance; the rules above are reversible and constrain no package.
