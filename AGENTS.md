# AGENTS.md

Dandy: Flutter mobile app (iOS + Android) that sends a daily allergen and air quality update for the user's location.
See [README.md](README.md) for purpose and layout.

## Stack

- Flutter / Dart
- Targets: iOS, Android

## Conventions

- Spec first: write or update the spec before code.
- Keep changes small and focused.
- No new dependencies without a stated reason.
- Before calling work done: `flutter analyze` and `flutter test` pass (once the app exists).

## Commits

Template: `<work-item-type>(<work-item-number>): <summary>`

Work item types and numbers are not defined yet. Until they are, use `doc:` with no number:

```
doc: describe app purpose in README
```

## Attribution

No AI attribution anywhere: no `Co-Authored-By` trailers, no "Generated with" lines, no tool credits in commits,
PR descriptions, code comments, or documentation.

## Considerations (TBD, defined live)

- Specht Configuration
- Agent Workflow
- Sourcing Agents from external places
- use for multiple tools
