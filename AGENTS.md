# AGENTS.md

Dandy: Flutter mobile app (iOS + Android) that sends a daily allergen and air quality update for the user's location.
See [README.md](README.md) for purpose and layout.

## Stack

- Flutter / Dart
- Targets: iOS, Android

## Specification-Driven Development

- Method: [`sdd-conventions`](.claude/skills/sdd-conventions/SKILL.md) from [RLittlesII/agents](https://github.com/RLittlesII/agents).
- Repository specifics: [`dandy-conventions`](skills/dandy-conventions/SKILL.md).
- Setup: run `skillfile install` first. See [README § Agents](README.md#agents).

## Conventions

- Spec first: write or update the spec before code.
- Keep changes small and focused.
- No new dependencies without a stated reason.
- Before calling work done: `flutter analyze` and `flutter test` pass (once the app exists).
- Specs and records follow [Specht](.specht/manifest.json): mint ids with `mcp__specht__mint`
  (fallback `dotnet specht mint <type>`), never by hand; `mcp__specht__check` (fallback `dotnet specht`) passes
  before calling work done. See [`dandy-conventions` § Specht](skills/dandy-conventions/SKILL.md#specht).
- Work items live in `**/.issue/` (local source of truth, mirrored to GitHub one way). Never edit the GitHub copy.

## Commits

Template: `<work-item-type>(<work-item-number>): <summary>`, the type and id from the work item the commit
delivers. The body opens with `Delivers <id>`, or `Specifies <feature path>` when authoring a specification:

```
chore(0011): adopt release categories and commit citations

Delivers 0011
```

- The delivering pull request writes `status: done` and the `closed:` date into every item it finishes, before
  it opens. Nobody closes a mirrored issue by hand or with `Closes`; the mirror closes it from the item.
- Each pull request carries exactly one release category label, chosen by what it delivers; the vocabulary is
  [`.github/release.yml`](.github/release.yml). Labels categorize release notes only, never delivery state.

### Prompts

Work driven by a prompt file in `prompts/` (`*.prompt.md`) commits that file with the work.

- Stage the prompt file in the same commit as the change it produced. Work spanning several commits: include it in the first.
- A pasted prompt counts when its text matches an uncommitted file in `prompts/`: check `git status prompts/` before committing.
- Commit the prompt as written. Do not edit or "fix" it after the fact.

## Attribution

No AI attribution anywhere: no `Co-Authored-By` trailers, no "Generated with" lines, no tool credits in commits,
PR descriptions, code comments, or documentation.

## Considerations (TBD, defined live)

- Specht Configuration
- Agent Workflow
- Sourcing Agents from external places
- use for multiple tools

## Caveman

Respond terse like smart caveman. All technical substance stay. Only fluff die.

Rules:
- Drop: articles (a/an/the), filler (just/really/basically), pleasantries, hedging
- Fragments OK. Short synonyms. Technical terms exact. Code unchanged.
- Pattern: [thing] [action] [reason]. [next step].
- Not: "Sure! I'd be happy to help you with that."
- Yes: "Bug in auth middleware. Fix:"

Switch level: /caveman lite|full|ultra|wenyan
Stop: "stop caveman" or "normal mode"

Auto-Clarity: drop caveman for security warnings, irreversible actions, user confused. Resume after.

Boundaries: code/commits/PRs written normal.
