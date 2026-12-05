---
name: dandy-conventions
description: Dandy's companion to sdd-conventions. Names this repository's paths, commands, stack and tracker. Read before any spec, design, test or implementation work in Dandy.
---

# dandy-conventions

Companion skill for [`sdd-conventions`](../sdd-conventions/SKILL.md). It names where
the method's rules land in this repository and restates none of them.

Stub: areas marked **Not established** are decided in later episodes (see `EPISODES.md`).
Until then, an agent that needs one asks the human rather than inventing it.

## Layout

- Flutter app (iOS + Android) at the repository root once scaffolded: `lib/`, `test/`,
  `android/`, `ios/`, `pubspec.yaml`.
- Agent tooling: `Skillfile` + `Skillfile.lock` (sourced), `.claude/commands/`,
  `.codex/agents/`, `.agents/skills/<command>/` (committed; Skillfile cannot source them).
- This skill: `skills/dandy-conventions/SKILL.md`.

## Coding

- Language: Dart / Flutter.
- Format: `dart format .`
- Analyze: `flutter analyze`
- Build: `flutter build apk` / `flutter build ios` (once scaffolded).
- Dependencies: no new package without a stated reason, agreed per
  [`technology-decisions`](../technology-decisions/SKILL.md).
- Architecture (Bloc, Cqrsz, Dartz, Injectable): **Not established**.

## Delivery

- Tracker: Specht local work items in `**/.issue/` (source of truth), mirrored one way to GitHub issues by
  `.github/workflows/mirror.yml`. Mint ids with `dotnet specht mint <type>`; `dotnet specht` must pass.
- Commits: `<work-item-type>(<work-item-number>): <summary>`; `doc:` with no number
  until work item types exist (see `AGENTS.md`).
- Branches, merge strategy: **Not established**.

## Testing

- Run: `flutter test`
- Tiers: unit and widget tests under `test/`; integration tier **Not established**.
- Scenario execution (BDD) and coverage threshold: **Not established**.

## Questions

- Answers recorded in the owning specification, or the owning epic before one exists; settled questions: none yet.

## Working records

- Prompts that drove a change: `prompts/*.prompt.md`, committed with that change.

## Scratch

- **Not established.** Do not commit experiments.

## Release

- Versioning, changelog, store publishing: **Not established**.

## Specs

- Default layout from [`sdd-conventions`](../sdd-conventions/SKILL.md) § "Spec layout".
- Epics, as in Specht: `epics/<NNNN>-<slug>/epic.md`, `<NNNN>` the next number from `.issue/.sequence`.
  The epic file is the discovery record: the confirmed need, personas, success criteria, candidate cut and
  open questions. Features are `F<n>` within their epic, cited `<NNNN>-F<n>`. An epic's open questions are
  `OQ-<n>`, cited `<NNNN> OQ-<n>`: Specht mints a question id only for a Feature.
- Before the Flutter app is scaffolded, a Feature's specification may sit in the planned code folder,
  `lib/<area>/.spec/`, ahead of its code: an exception to the method's rule that no empty code folder hosts one
  (owner, 2026-12-05). Once the Flutter app is scaffolded (`pubspec.yaml` exists) the default rule applies again.
- Glossary: `.spec/glossary.md`, one for the repository.
- Ids: the forms and grammars are `ids` and `identifiers` in [`.specht/manifest.json`](../../.specht/manifest.json);
  every Feature declares `claim_prefix`. Get an id, including one used as an example, from
  `dotnet specht mint <type> [--feature <dir>]`; never restate the forms or type an id by hand.

## Next work

- **Not established** until the tracker is configured.

## Benchmarking

- **Not established.**
