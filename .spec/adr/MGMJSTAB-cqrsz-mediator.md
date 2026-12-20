---
title: "ADR-MGMJSTAB: Cqrsz mediates between callers and the domain"
description: "Blocs and the headless entry send commands and queries through the owner's private cqrsz package, consumed as a git dependency pinned to a commit; its repository, commit and API are supplied later"
type: adr
---

# ADR-MGMJSTAB: Cqrsz mediates between callers and the domain

## Status

accepted

## Context

- Owner, 2026-12-20, item `0017`: Cqrsz is a firm requirement; no alternative is compared.
- Owner, 2026-12-20: Cqrsz is the owner's private `cqrsz` package. Other owner repositories consume it as a git dependency pinned to a commit hash; the owner supplies the repository URL and commit later. No public package substitutes for it.
- `README.md` § Private Libraries lists Cqrsz. `https://pub.dev/packages/cqrsz` returns 404 (checked 2026-12-20).
- ADR-WGIGIEVF: a screen and the push-woken headless run (`0002` OQ-13) call the same domain logic; `0002-F1` reads `0003-F3`'s allergen list across Features.

| Fact              | Value                                                  |
| ----------------- | ------------------------------------------------------ |
| Package           | `cqrsz`                                                |
| Source            | Private git repository, pinned by commit hash          |
| Publisher         | Repository owner; not on pub.dev                       |
| Version or commit | Open                                                   |
| Dart SDK, licence | Open                                                   |

## Decision drivers

1. One entry to the domain for a screen and for the headless run.
2. Handlers test without a UI, against repository contracts.
3. A Feature reads another's data only through a query, never its `data/` or `ui/`.

## Considered options

1. Cqrsz: the owner's firm requirement (owner, 2026-12-20, item `0017`). No alternatives compared.

## Decision

- A command changes state; a query reads. Each message has one handler, which depends only on repository contracts and domain services.
- Blocs and the headless entry send messages through the cqrsz mediator and nothing else reaches a handler.
- Until cqrsz's API is known, `dandy-architecture` names messages, handlers, the mediator and registration generically; its names are aligned to cqrsz once the setup is supplied.

## Consequences

- `pubspec.yaml` declares `cqrsz` as a git dependency with the commit as its `ref`; every developer machine and any CI build need read access to the private repository.
- A store release ships cqrsz, so its licence must permit that (both epics' release constraint).

**Open.** None blocks this ADR.

| Unknown                                                                                                       | Blocks                                              | Answered by      |
| ------------------------------------------------------------------------------------------------------------- | --------------------------------------------------- | ---------------- |
| Repository URL and commit                                                                                     | Scaffolding: the `pubspec.yaml` entry                | Owner            |
| API: base command, query and handler types, the send call, handler registration, live (stream) queries, and whether a stray throw becomes a failure value | Any rule naming a cqrsz type; the first handler     | Owner's setup    |
| Dart SDK constraint, and whether cqrsz depends on Flutter: `domain/` imports no Flutter (ADR-WGIGIEVF)          | Scaffolding; the domain import rule                 | Owner's setup    |
| Whether handlers resolve through get_it (ADR-QLVZKDVT)                                                         | Container wiring                                    | Owner's setup    |
| Licence, and whether it permits a store release                                                               | Public release                                      | Owner            |
| CI access to the private repository                                                                           | A CI build; CI is not established                   | Build owner      |
