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
├── AGENTS.md      # Instructions for AI coding agents
├── EPISODES.md    # Episode log for the live sessions
├── LICENSE
└── README.md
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

## Agents

- [Agents](https://github.com/RLittlesII/agents)

## Private Libraries

- Cqrsz
- Structured Logging
