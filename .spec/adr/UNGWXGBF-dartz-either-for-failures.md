---
title: "ADR-UNGWXGBF: Dartz Either carries failures and Option carries absence"
description: "Contracts and handlers return Dartz Either for expected failures and Option for expected absence; consumers fold rather than switch, and import Dartz by name"
type: adr
---

# ADR-UNGWXGBF: Dartz Either carries failures and Option carries absence

## Status

accepted

## Context

- Owner, 2026-12-20, item `0017`: Dartz is a firm requirement; no alternative is compared.
- `0002` R6: a fetch that fails at the morning time produces a notice and a later update; an unavailable reading is an expected outcome, not a crash.
- Package, checked on pub.dev 2026-12-20:

| Package                                   | Version | Published  | Publisher                   | Dart SDK            | Licence | Pub points | Tags                    |
| ----------------------------------------- | ------- | ---------- | --------------------------- | ------------------- | ------- | ---------- | ----------------------- |
| [`dartz`](https://pub.dev/packages/dartz) | 0.10.1  | 2021-12-03 | None (no verified publisher) | `>=2.12.0 <3.0.0`   | MIT     | 130/160    | null-safe, Dart 3 compatible |

- pub.dev tags 0.10.1 Dart 3 compatible: Dart 3 resolves a null-safe package whose SDK upper bound is `<3.0.0`. No release since 2021-12-03; the package is not marked discontinued.
- Dartz source: `Either` is an `abstract class` with `Left` and `Right` subclasses, not `sealed` (`lib/src/either.dart`); a Dart 3 `switch` over it is not exhaustive. `package:dartz/dartz.dart` exports `State<S, A>` (`lib/src/state.dart`), which collides with Flutter's `State` in a file importing both. `Unit` and `unit` are exported.

## Decision drivers

1. Expected failures cross layers as values; no exception crosses a layer (ADR-UHHQUAMQ).
2. A caller cannot ignore a failure or an absent value by accident.
3. One failure carrier across the app.

## Considered options

1. Dartz: the owner's firm requirement (owner, 2026-12-20, item `0017`). No alternatives compared.

## Decision

- Repository contracts and handlers return `Either<Failure, T>`, in a `Future` or, for a live read, a `Stream`. A command's success is `Unit`.
- Expected absence at a contract or handler boundary is `Option<T>`, not a nullable return.
- Consumers use `fold`, never a `switch` over `Either`.
- Import Dartz by name (`show Either, Left, Right, Option, Some, None, Unit, unit`), never whole.
- No other Either, Result or Option type, home-grown or from another package.
- A failure family is a Dart 3 `sealed` class per Feature, extending a non-sealed core base: a `sealed` class's direct subtypes must share its library, so a core sealed base could not be extended by a Feature.

## Consequences

- `switch` stays exhaustive over a Feature's sealed failure family, inside a `fold`.
- Maintenance risk: no release in five years and no verified publisher. A Dart release that breaks it reopens this choice under `technology-decisions`; it authorizes no automatic replacement.
- Nothing open blocks this choice.
