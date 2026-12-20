---
title: "ADR-QLVZKDVT: Injectable generates the get_it container"
description: "Classes take dependencies through their constructors; Injectable annotations generate get_it registration, and only composition roots resolve from the container"
type: adr
---

# ADR-QLVZKDVT: Injectable generates the get_it container

## Status

accepted

## Context

- Owner, 2026-12-20, item `0017`: Injectable is a firm requirement; no alternative is compared.
- ADR-WGIGIEVF: two composition roots, the app and the push-woken headless entry, build one object graph; an in-memory source stands in for one not yet available.
- Packages, checked on pub.dev 2026-12-20:

| Package                                                                 | Role                  | Version | Published  | Publisher                | Dart SDK          | Licence      | Pub points |
| ----------------------------------------------------------------------- | --------------------- | ------- | ---------- | ------------------------ | ----------------- | ------------ | ---------- |
| [`injectable`](https://pub.dev/packages/injectable)                     | Annotations           | 3.0.0   | 2026-04-20 | codeness.ly (verified)   | `>=3.8.0 <4.0.0`  | MIT          | 160/160    |
| [`get_it`](https://pub.dev/packages/get_it)                             | Container             | 9.3.0   | 2026-09-19 | flutter-it.dev (verified) | `>=3.0.0 <4.0.0`  | MIT          | 160/160    |
| [`injectable_generator`](https://pub.dev/packages/injectable_generator) | Generator, dev        | 3.1.4   | 2026-12-06 | codeness.ly (verified)   | `>=3.12.0 <4.0.0` | MIT          | 140/160    |
| [`build_runner`](https://pub.dev/packages/build_runner)                 | Code generation, dev  | 2.17.2  | 2026-12-16 | tools.dart.dev (verified) | `^3.11.0`         | BSD-3-Clause | 160/160    |

- All four are null-safe and tagged Dart 3 compatible. Injectable's changelog sets its get_it constraint to `8.3.0 <= 10.0.0` (2.7.0) and removes `includeMicroPackages` and `usesNullSafety` (3.0.0).
- Injectable's README: `@InjectableInit` on a top-level `configureDependencies()`, generating `<file>.config.dart` with `getIt.init()`; `@injectable`, `@LazySingleton(as: T)`, `@module`, `@Environment`, `@preResolve`.

## Decision drivers

1. Every class is testable by passing doubles to its constructor.
2. Both composition roots register the same graph without hand-written wiring.
3. A stand-in source is swapped in one place.

## Considered options

1. Injectable: the owner's firm requirement (owner, 2026-12-20, item `0017`). No alternatives compared.

## Decision

- Injectable annotations generate get_it registration; `get_it` is the container. `injectable_generator` and `build_runner` follow from the choice.
- Dependencies arrive as named, `required` constructor parameters.
- Only composition roots resolve from the container: `main.dart`, the headless entry, `routes/`, screen builders and `*_module.dart`.

## Consequences

- Code generation runs before analysis and tests on a fresh checkout.
- The headless entry calls `configureDependencies()` itself: where the push client (open in ADR-WGIGIEVF) runs it in its own isolate, that isolate shares no container with the app's.
- How cqrsz handlers resolve, through get_it or its own registry, is open in ADR-MGMJSTAB.
- Nothing open blocks this choice.
