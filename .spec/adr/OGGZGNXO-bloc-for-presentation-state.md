---
title: "ADR-OGGZGNXO: Bloc carries presentation state"
description: "Screens hold their state in event-driven blocs from the bloc package, bound to widgets by flutter_bloc; a bloc reaches the domain only through the mediator"
type: adr
---

# ADR-OGGZGNXO: Bloc carries presentation state

## Status

accepted

## Context

- Owner, 2026-12-20, item `0017`: Bloc is a firm requirement; no alternative is compared.
- ADR-WGIGIEVF: `ui/` reaches the domain only through the mediator (ADR-MGMJSTAB); the push-woken headless run has no UI.
- Packages, checked on pub.dev 2026-12-20:

| Package                                                 | Version | Published  | Publisher                  | Dart SDK  | Licence | Pub points | Tags                                   |
| ------------------------------------------------------- | ------- | ---------- | -------------------------- | --------- | ------- | ---------- | -------------------------------------- |
| [`bloc`](https://pub.dev/packages/bloc)                 | 9.2.3   | 2026-12-07 | bloclibrary.dev (verified) | `^3.14.0` | MIT     | 160/160    | Flutter Favorite, null-safe, Dart 3    |
| [`flutter_bloc`](https://pub.dev/packages/flutter_bloc) | 9.1.4   | 2026-12-16 | bloclibrary.dev (verified) | `^3.14.0` | MIT     | 160/160    | Flutter Favorite, null-safe, Dart 3    |

## Decision drivers

1. Screen state changes only by explicit transitions (ADR-UHHQUAMQ).
2. A screen's behaviour is testable without rendering it.
3. Widgets hold no business logic; the domain runs without them (ADR-WGIGIEVF driver 1).

## Considered options

1. Bloc: the owner's firm requirement (owner, 2026-12-20, item `0017`). No alternatives compared.

## Decision

- `bloc` holds state; `flutter_bloc` binds it to widgets (`BlocProvider`, `BlocBuilder`). A Flutter app using Bloc needs both.
- Blocs are event-driven `Bloc` subclasses, one per screen-sized concern; events and states are Dart 3 `sealed` families in the bloc's `part` files. `Cubit` is not used.
- A bloc sends commands and queries through the mediator and folds each result into a state. It never holds a repository, source or service, and never runs in the headless path.

## Consequences

- The toolchain needs Dart 3.14 or later: `bloc`, `flutter_bloc` and `bloc_test` declare `^3.14.0`. Flutter stable 3.50.3 (2026-12-10) carries Dart 3.14.3.
- `emit` drops a state equal to the current one, so states need value equality over every field. Equatable 3.0.0 (fluttercommunity.dev, MIT) is the bloc documentation's companion; adopting it is open in ADR-WGIGIEVF.
- `bloc_test` 10.0.2 (bloclibrary.dev, MIT, `^3.14.0`) tests emitted state sequences; adopting it is open in ADR-WGIGIEVF.
- Nothing open blocks this choice.
