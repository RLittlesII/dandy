# dandy

A sample application that demonstrates my use of specification driven development in front of a live studio audience

## Purpose

Dandy delivers daily updates on environmental allergens for your current location.

The primary user is my wife. Our dog has bad environmental allergies, and every morning she gets a notification
listing which allergens are high so she can cross-reference them against the dog's known allergies.

- **Morning update** — a notification each morning summarizing high allergens nearby.
- **Allergen list** — the full list stays browsable after the morning update.
- **Intraday deltas** — when sources provide them, changes throughout the day are surfaced.
- **Breathing conditions** — the dog is a short-nosed (brachycephalic) breed, so air quality matters too.
  Example: Saharan dust plumes crossing the Atlantic.

## Feature Demo

_Coming soon — screenshots / GIF here._

## Technology

- **Framework:** [Flutter](https://flutter.dev) (Dart)
- **Targets:** iOS, Android
- **Notifications:** local notifications for the scheduled morning update; push (FCM / APNs) as needed
- **Location:** device location to scope allergen data
- **Data sources:** public allergen and air quality APIs. Candidates (not final):
  - [Google Pollen API](https://developers.google.com/maps/documentation/pollen)
  - [Open-Meteo Air Quality](https://open-meteo.com/en/docs/air-quality-api) (pollen, dust, aerosol optical depth)
  - [Tomorrow.io](https://www.tomorrow.io/)
  - [Ambee](https://www.getambee.com/)
  - [EPA AirNow](https://docs.airnowapi.org/)

## Repository Layout

```
.
├── .agents/skills/                # Codex command skills (committed) + Skillfile-installed skills (ignored)
├── .claude/commands/              # Claude Code commands
├── .codex/agents/                 # Codex role agents
├── .github/workflows/mirror.yml   # Mirrors local work items to GitHub issues
├── .husky/                        # Git hooks (Husky.Net); graphify rebuilds
├── .issue/                        # Local work items, .sequence, .goal
├── .spec/templates/item.yml       # Work-item template
├── .specht/                       # Specht manifest, schemas, templates
├── .mcp.json                      # Project MCP servers (specht)
├── prompts/                       # Prompts that drove each change
├── skills/                        # Repository-owned skills (dandy-conventions)
├── AGENTS.md                      # Instructions for AI coding agents
├── CLAUDE.md                      # Claude Code entry; imports AGENTS.md
├── EPISODES.md                    # Episode log for the live sessions
├── dotnet-tools.json              # Pinned dotnet tools (specht, husky)
├── LICENSE
├── README.md
├── Skillfile                      # Skills and agents to install
└── Skillfile.lock                 # Pinned upstream SHAs
```

Planned once the Flutter app is scaffolded:

```
.
├── lib/           # Dart application code
├── test/          # Unit and widget tests
├── android/       # Android host project
├── ios/           # iOS host project
└── pubspec.yaml   # Dart / Flutter dependencies
```

## Tools

- [Caveman](https://github.com/juliusbrussee/caveman)
- [Graphify](https://github.com/Graphify-Labs/graphify)
- [Neo4j](https://neo4j.com/docs/operations-manual/current/docker/introduction/)
- [Specht](https://github.com/RLittlesII/specht)

### Setup

Prerequisites: .NET SDK, [graphify](https://github.com/Graphify-Labs/graphify) on `PATH`, Docker for Neo4j.

```sh
dotnet tool restore     # specht 0.8.1-preview, specht-mcp, husky
dotnet husky install    # git hooks: graphify rebuild on commit / branch switch
git config merge.graphify.driver "graphify merge-driver %O %A %B"
dotnet specht           # check the specification tree
```

- **Specht** — manifest in `.specht/manifest.json`. Claims, Scenarios, a Feature's open questions, Decisions, ADRs and Lessons use
  uppercase nanoid ids from `mcp__specht__mint` or `dotnet specht mint <type>` (6 letters or digits; 8 letters for ADRs and Lessons). Epics take
  the next work-item number (`epics/<NNNN>-<slug>/epic.md`); Features are `F<n>` within their epic, cited
  `<NNNN>-F<n>`, as in Specht. An epic's open questions stay `OQ-<n>`: Specht mints a question id only for a Feature.
- **Specht MCP** — `.mcp.json` serves `check`, `mint`, `explain`, `manifest` and `rules` to agents
  (`dotnet specht-mcp`); agents prefer it over the CLI. See `skills/dandy-conventions/SKILL.md` § Specht.
- **Work items** — local files are the source of truth: `**/.issue/<NNNN>-<slug>.yml` (see
  `.spec/templates/item.yml`), the last id in `.issue/.sequence`, milestones in `.issue/.goal`. On push to `main`,
  `.github/workflows/mirror.yml` mirrors them one way to GitHub issues and milestones.
- **Graphify** — `CLAUDE.md` section and Claude Code hooks in `.claude/settings.json`; Husky.Net hooks rebuild
  `graphify-out/` in the background (`GRAPHIFY_SKIP_HOOK=1` to skip).
- **Neo4j** — MCP server named `knowledge`, configured per developer (local scope), not committed.
- **Caveman** — rule files for Cursor, Windsurf, Cline, Copilot, OpenCode and `AGENTS.md`.

## Agents

Specification-driven development roles, method skills and commands come from
[RLittlesII/agents](https://github.com/RLittlesII/agents), shared by Claude Code and Codex.
[Skillfile](https://github.com/eljulians/skillfile) installs them; `Skillfile.lock` pins the upstream SHA.

```sh
skillfile install            # after cloning: deploy skills and agents
skillfile install --update   # move to the latest RLittlesII/agents main
```

| What | Source | Installed to | Committed |
| --- | --- | --- | --- |
| Method skills + `dandy-conventions` | `Skillfile` | `.claude/skills/`, `.agents/skills/` | No |
| Role agents (Claude) | `Skillfile` | `.claude/agents/` | No |
| Claude commands (`/spec`, `/groom`, ...) | copied from RLittlesII/agents | `.claude/commands/` | Yes |
| Codex role agents (TOML) | copied from RLittlesII/agents | `.codex/agents/` | Yes |
| Codex command skills (`$spec`, `$groom`, ...) | copied from RLittlesII/agents | `.agents/skills/<command>/` | Yes |

Skillfile sources only Markdown skills and agents, so commands and Codex TOML agents are committed copies
taken from the same SHA as `Skillfile.lock`. Codex agents point at `.claude/agents/<role>.md` for their
role contract, so run `skillfile install` before using either host.

The companion skill [`dandy-conventions`](skills/dandy-conventions/SKILL.md) names this repository's paths,
commands and stack for the method.

## Private Libraries

- Cqrsz
- Structured Logging
