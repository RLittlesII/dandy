---
title: "ADR-WGIGIEVF: Feature-first slices with inward-pointing layers"
description: "Each Feature is one folder under lib/ holding its specification, items and its domain, data and ui layers; ui reaches domain through the mediator, data implements domain contracts, and every outside capability sits in a data source behind a contract"
type: adr
---

# ADR-WGIGIEVF: Feature-first slices with inward-pointing layers

## Status

accepted

## Context

- Dandy is a Flutter app for iOS and Android, not yet scaffolded (no `pubspec.yaml`). `dandy-conventions` marked architecture **Not established**; item `0017` records it.
- Owner, 2026-12-20, item `0017`: start from the draft in `c36244d` (feature-first slices; domain, data and ui layers; CQRS mediator; Either failures; Bloc; constructor injection) and refine it. Bloc, Cqrsz, Dartz, Functional, Injectable and BDD are firm requirements: ADR-OGGZGNXO, ADR-MGMJSTAB, ADR-UNGWXGBF, ADR-UHHQUAMQ, ADR-QLVZKDVT, ADR-MBSLXIGL.
- Owner, 2026-12-20, item `0017`: accepted this layout, the two composition roots and the Bloc ADR's "Cubit is not used" rule.
- A Feature's specification sits in the narrowest folder covering its code; `dandy-conventions` § Specs places Features at `lib/<area>/.spec/` (`0003-F3` at `lib/allergens/.spec/`).
- Epic `0002` constraints that shape structure: a Dandy server wakes the device by push, and the device fetches, matches and words the notification while the app is closed (`0002` OQ-13); keyed sources only through a Dandy proxy (`0002` OQ-14); location read only in use, the last saved one used later (`0002` OQ-15); readings cached on the device until the source next updates (`0002` OQ-22); 14 Dandy days of history on the device (`0002` OQ-26); opt-in crash reports with no identifier (`0002` OQ-25).
- Epic `0003`: profiles stay on the device (`0003` OQ-2); a match is a function of one profile and one set of conditions (candidate B).
- Both epics: no choice may block a later store release.

## Decision drivers

1. The same domain logic runs from a screen and from a push-woken run with no UI (`0002` OQ-13).
2. Every outside effect is substitutable in a test: no network, an injected clock (`test-from-scenarios`).
3. A Feature's specification, items and code share one folder (`sdd-conventions` § Spec layout).
4. Readings stay browsable from the device without a fetch (`0002` R3, OQ-21, OQ-22).
5. Nothing here blocks a store release.

## Considered options

1. Feature-first slices, each with `domain/`, `data/`, `ui/`, and shared code in `core/`: the owner's draft `c36244d`.
2. Layer-first trees (`lib/domain/`, `lib/data/`, `lib/ui/`): spreads one Feature over three trees, leaving no folder narrower than `lib/` to hold its specification (driver 3).

## Decision

Option 1, as refined in [`dandy-architecture`](../../skills/dandy-architecture/SKILL.md):

- **Slices.** `lib/<feature>/` holds `.spec/`, `.issue/`, `domain/`, `data/`, `ui/`. Code moves to `lib/core/` when a second Feature needs it. App-wide slices: `routes/`, `theme/`, `localization/`.
- **Direction.** `ui` → mediator → `domain` ← `data`; every layer may use `core`. `domain` imports no Flutter, no I/O package, no `data/` or `ui/`.
- **Outside capabilities.** Proxy HTTP, location, local storage, notification display, push token, clock and crash reporting are each a source in the owning Feature's `data/sources/`, behind a contract the domain reaches through a repository contract.
- **Composition roots.** `main.dart` for the app and a headless entry for push-woken work (driver 1); each configures the container and sends through the mediator, holding no logic.

## Consequences

- Domain and handlers test in pure Dart; one handler serves both the screen and the headless run.
- Cost: more files per Feature (a message and handler per use case, a contract and implementation per source); cross-Feature reuse only through the mediator or promotion to `core/`; two composition roots register one graph.

**Open.** Each is a technology decision under `technology-decisions`; none is chosen here. Spike `0013` owns the remaining choices.

| Open choice                                                                        | Driver                                   | Blocks                                       |
| ---------------------------------------------------------------------------------- | ---------------------------------------- | -------------------------------------------- |
| Push client (wake on schedule)                                                     | `0002` OQ-13                             | `0002-F2`, `0002-F4`, `0002-F5` design       |
| Local notification display                                                         | `0002` R2                                | `0002-F2` design                             |
| Location package                                                                   | `0002` OQ-15                             | `0002-F1` design                             |
| Local persistence: reading cache, history, profiles, settings, saved location      | `0002` OQ-22, OQ-26; `0003` OQ-2         | `0002-F1`, `0002-F3`, `0002-F6`, `0003-F1` design |
| HTTP client to the proxy                                                           | `0002` OQ-14                             | `0002-F1` design                             |
| Crash reporting                                                                    | `0002` OQ-25                             | First release                                |
| Logger for `core/logging/`; `README.md` § Private Libraries lists Structured Logging | Draft `c36244d`                          | Scaffolding                                  |
| Router                                                                             | Draft `c36244d` `routes/`                | First screen                                 |
| Value equality for entities, messages and states; equatable 3.0.0 proposed         | ADR-OGGZGNXO                             | Scaffolding                                  |
| Mock library; mocktail 1.0.5 or mockito 5.9.1                                       | `test-from-scenarios`                    | First test                                   |
| Bloc test helper; bloc_test 10.0.2 proposed                                        | ADR-OGGZGNXO                             | First bloc test                              |
| Whether build_runner output is committed                                           | ADR-QLVZKDVT, ADR-MBSLXIGL               | Scaffolding                                  |
