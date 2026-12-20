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
- This skill: `skills/dandy-conventions/SKILL.md`; architecture rules: `skills/dandy-architecture/SKILL.md`.

## Coding

- Language: Dart / Flutter.
- Format: `dart format .`
- Analyze: `flutter analyze`
- Build: `flutter build apk` / `flutter build ios` (once scaffolded).
- Dependencies: no new package without a stated reason, agreed per
  [`technology-decisions`](../technology-decisions/SKILL.md).
- Architecture and feature folder layout: [`dandy-architecture`](../dandy-architecture/SKILL.md).

## Delivery

- Tracker: Specht local work items in `**/.issue/` (source of truth), mirrored one way to GitHub issues by
  `.github/workflows/mirror.yml`. Mint ids and run the checker through Specht (see § Specht); the check must pass.
- Commits: `<work-item-type>(<work-item-number>): <summary>`, body opening `Delivers <id>` or
  `Specifies <feature path>` (see `AGENTS.md` § Commits).
- Done: the delivering pull request sets `status: done` and `closed:` on every item it finishes before it opens;
  the mirror closes the GitHub issue on merge.
- Release notes: one category label per pull request, vocabulary in `.github/release.yml`.
- Branches, merge strategy: **Not established**.

## Roles

- A command that convenes roles: the lead starts each role as its own agent (`.claude/agents/<role>.md`) and
  routes between them. It never writes a role's artifact itself; when unsure, it asks.

## Testing

- Run: `flutter test`
- Tiers: unit and widget tests under `test/`; integration tier **Not established**.
- Scenario execution (BDD): [`dandy-architecture`](../dandy-architecture/SKILL.md) § 11.
- Coverage threshold: **Not established**.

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
  `mcp__specht__mint` (§ Specht); never restate the forms or type an id by hand.

## Specht

- MCP server `specht` in `.mcp.json` (`dotnet specht-mcp --root .`). Use its tools first:

  | Need                        | MCP tool                                 | CLI fallback                             |
  | --------------------------- | ---------------------------------------- | ---------------------------------------- |
  | Check the specification tree | `mcp__specht__check` (`strict: true` for `--strict`) | `dotnet specht` |
  | Mint an id                  | `mcp__specht__mint` (`type`, `feature`)  | `dotnet specht mint <type> [--feature <dir>]` |
  | Explain a rule id           | `mcp__specht__explain` (`rule`)          | `dotnet specht --explain <rule>`         |
  | Manifest in effect          | `mcp__specht__manifest`                  | `dotnet specht manifest --json`          |
  | Rules of the pinned schema  | `mcp__specht__rules`                     | `dotnet specht rules --json`             |

- Read the manifest and rules through these tools, not by parsing `.specht/manifest.json` by hand.
- Use the CLI when the server is not available: CI, Codex (no project MCP config), or a role whose tools omit it.
- All five tools are read-only (`mint` writes no file) and allowed in `.claude/settings.json`.

## Next work

- Queue: Specht work items in `**/.issue/` (see Delivery); specifications at the default layout.
- Dandy adds three rules to [`next`](../next/SKILL.md), pending upstream adoption in
  `rlittlesii/agents`. Everything else in `next` holds unchanged.

1. **Start now first.** Open the report with a definitive *Start now* list: one row per
   open lane with its head item, Feature, stage, and any finish blocker (rule 2). Then
   the Feature comparison and completion paths. Amends `next` B-001 ordering in Dandy only.
   An empty list is stated, with the reason each lane is closed.
2. **Blocked to start vs blocked to finish.** Keep the two apart for every candidate.
   - *Blocked to start*: the head's own stage gate fails (missing approval, a blocking
     question, an undelivered implementation prerequisite, an occupied lane or Feature).
     Not offered; name the gate.
   - *Blocked to finish*: the head can start now but cannot reach delivered until named
     work lands (design proceeding while implementation prerequisites are open, a
     dependency in review, a pending spec-prep head from rule 3). Offered, with the
     finish blocker and its owner named.
   A finish blocker never withholds a start.
3. **Spec clash: reconcile first.** Two candidate heads that would edit the same
   specification file (`.spec/README.md`, a `*.feature`, a decision record) share an edit.
   Default: recommend one *spec-prep* head that makes both lanes' specification edits in
   one change; both lanes open once it is delivered. Defer instead (queue the lower-ranked
   lane behind the other) when the prep needs an unresolved decision or open question, or
   when one lane's specification change depends on the other's outcome. State the evidence
   and uncertainty for each clash. Filing the spec-prep item is grooming, not part of `next`.

## Benchmarking

- **Not established.**
