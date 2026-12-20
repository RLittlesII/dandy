---
name: dandy-architecture
description: Dandy's feature folder layout and architectural rules — feature-first slices with domain, data and ui layers, a Cqrsz mediator between callers and the domain, Dartz failures, Bloc state, Injectable wiring, outside capabilities behind source contracts, and scenarios run as tests. Read before designing, testing or implementing code under lib/ or test/.
---

# dandy-architecture

Where code goes in Dandy and which way it may depend. Companion to
[`dandy-conventions`](../dandy-conventions/SKILL.md); the method itself is
[`sdd-conventions`](../sdd-conventions/SKILL.md).

The rules follow these accepted repository-wide ADRs.

| Subject                                   | ADR                                                                         |
| ----------------------------------------- | --------------------------------------------------------------------------- |
| Layout, dependency direction, open choices | [ADR-WGIGIEVF](../../.spec/adr/WGIGIEVF-feature-first-layered-architecture.md) |
| Bloc                                      | [ADR-OGGZGNXO](../../.spec/adr/OGGZGNXO-bloc-for-presentation-state.md)      |
| Cqrsz                                     | [ADR-MGMJSTAB](../../.spec/adr/MGMJSTAB-cqrsz-mediator.md)                   |
| Dartz                                     | [ADR-UNGWXGBF](../../.spec/adr/UNGWXGBF-dartz-either-for-failures.md)        |
| Functional core                           | [ADR-UHHQUAMQ](../../.spec/adr/UHHQUAMQ-functional-core.md)                  |
| Injectable                                | [ADR-QLVZKDVT](../../.spec/adr/QLVZKDVT-injectable-dependency-injection.md)  |
| BDD                                       | [ADR-MBSLXIGL](../../.spec/adr/MBSLXIGL-bdd-scenarios-run-as-tests.md)       |

Beyond the Flutter SDK's own packages, a package enters `pubspec.yaml` only when an accepted ADR
or a choice recorded under [`technology-decisions`](../technology-decisions/SKILL.md) names it.
ADR-WGIGIEVF lists the open ones.

## 1. Layout

Feature-first. Each feature is one folder directly under `lib/`, holding its specification,
work items and code. Layers live inside the feature, never at the top of `lib/`.

```
lib/
  main.dart                 app composition root: binding, container, configuration, runApp
  background.dart           headless composition root for push-woken work
  container.dart            configureDependencies() and its generated configuration
  core/                     building blocks used by two or more features
    bloc/                   base bloc, base event, base state
    cqrs/                   mediator failures and shared message bases, aligned to cqrsz
    domain/                 base entity, typed identity
    error/                  base failure (not sealed), data exceptions
    operations/             operation and operation result
    extensions/ logging/ services/
  routes/                   router, route enum, not-found screen
  theme/                    app theme, shaped like a feature
  localization/             translations and the localization delegate
  <feature>/
    .spec/  .issue/         specification and work items (see dandy-conventions)
    <feature>_module.dart   optional: bindings the generator cannot infer
    domain/
      entities/             immutable value types
      repositories/         abstract repository contracts
      commands/             one file per command: command and its handler
      queries/              one file per query: query, result and handler
      services/             orchestration across repositories
      error/                the feature's sealed failure family
    data/
      dto/                  wire and storage shapes and their mapping to entities
      sources/              source contracts and implementations (remote, local, platform, in-memory)
      repositories/         repository implementations
    ui/
      bloc/                 <feature>_bloc.dart, with part files <feature>_event.dart, <feature>_state.dart
      screens/              route targets
      widgets/              widgets private to the feature
test/
  <mirrors lib/>            one <name>_test.dart per source file, same relative path
  step/                     scenario step definitions
  fakes/ fixtures/          hand-written fakes and synthetic data
```

- A feature folder is named for the business capability (`allergens`, `forecast`), singular or
  plural as the domain says it, snake_case.
- A layer folder exists only when it has a file. Do not scaffold empty layers.
- Code moves to `core/` when a second feature needs it, not before.
- `theme/` and other app-wide slices follow the same `domain/ data/ ui/` shape.

## 2. Dependency direction

```mermaid
flowchart LR
    UI[ui] -->|mediator| Domain[domain]
    Data[data] --> Domain
    UI --> Core[core]
    Domain --> Core
    Data --> Core
```

- `domain/` imports only `core/`, Dart, `meta` (pinned by the Flutter SDK), Dartz by name,
  cqrsz, and the value-equality package once one is accepted. Never Flutter, `data/`, `ui/`, or an I/O, transport or platform
  package. cqrsz qualifies only if it is Flutter-free (open in ADR-MGMJSTAB).
- `data/` implements `domain/` contracts. It may import `domain/` and `core/`, never `ui/`.
- `ui/` reaches the domain only through the mediator: a bloc sends commands and queries; it never
  holds a repository, data source or service.
- A feature never imports another feature's `data/` or `ui/`. Cross-feature needs go through a
  command or query, or a contract promoted to `core/`.
- Only composition roots resolve from the container: `main.dart`, `background.dart`, `routes/`,
  screen builders and `*_module.dart`. No domain or data class calls the container.

## 3. Outside capabilities

- Everything outside the process (the Dandy proxy, location, local storage, notification
  display, the push token, the clock, crash reporting) is a source in the owning feature's
  `data/sources/`: an abstract contract and its implementations. One a second feature needs moves
  to `core/services/` with its contract.
- The domain reaches a source only through a repository contract. A repository contract covers
  effects as well as reads: store a reading, read the saved location, show a notification.
- A source contract exposes Dandy types only, never a package's, so the package behind it can
  change.
- Local persistence (reading cache, history, profiles, settings, saved location) is a local
  source; its storage shape is decided in the owning Feature's § 7.
- `background.dart` configures the container and sends commands through the mediator. No bloc,
  widget or `BuildContext` sits on that path, so every handler runs there unchanged.

## 4. Domain

- Entities are immutable, have `const` constructors and value equality over every field. An
  `empty()` factory may serve a ui initial state; it never stands for absence at a contract.
- Identity is a typed id wrapper, not a bare `String`. A base entity owns the id and generation.
- A repository contract is an abstract class whose methods return
  `Future<Either<Failure, T>>`, or `Stream<Either<Failure, T>>` for a live read. Expected absence
  is `Option<T>`, not a nullable. A short doc comment on each method states intent.
- A domain decision (match, threshold, Dandy day) is a pure function of its inputs. Time arrives
  from an injected clock; `domain/` never reads `DateTime.now()`.
- A domain service coordinates several repositories or operations and returns `Either`. It is
  injected, never constructed in place.
- Ordered side work (startup, refresh) is a list of operations injected into a service. An
  operation has a `canExecute` guard and an `execute` template method; adding a step means
  adding an operation, not editing the service.

## 5. CQRS mediator

Generic until cqrsz's API is supplied (ADR-MGMJSTAB); its base types and registration then
replace the wording here, and these names align to them.

- A **command** changes state and returns `Either<Failure, Unit>`. A **query** reads and returns
  `Either<Failure, Result>`. A live read returns `Stream<Either<Failure, Result>>`; how cqrsz
  carries it is open.
- One file holds one message and its handler: `domain/commands/<verb>_<noun>.dart`,
  `domain/queries/<verb>_<noun>.dart`.
- Names: `<Verb><Noun>Command`, `<Verb><Noun>Query`, `<Noun>Result`, `<Verb><Noun>Handler`.
- Messages and results are immutable, `const` where possible, with value equality over their
  inputs.
- A handler depends on repository contracts or domain services only, takes them through its
  constructor, and returns a failure as `Left`. A throw out of a handler is a defect.
- Every handler is registered with the mediator. A message without a registration is a defect.
- Only blocs and `background.dart` send messages.

## 6. Failures and exceptions

- Errors cross layers as values: `Either<Failure, T>` from Dartz. Consume it with `fold`, never a
  `switch`: Dartz's `Either` is not sealed, so a `switch` over it is not exhaustive.
- Import Dartz by name (`show Either, Left, Right, Option, Some, None, Unit, unit`). The whole
  library exports `State`, which collides with Flutter's.
- Data sources throw typed exceptions. The repository implementation is the only place that
  catches them, and maps each to a `Failure` subtype (connection, server, data access,
  empty). Nothing above a repository implementation catches an exception.
- The core `Failure` is an abstract base carrying a `message`, not `sealed`. Each feature's
  failures are one `sealed` class in `<feature>/domain/error/` extending it, with every case in
  that file: a `sealed` class's direct subtypes must share its library.
- The bloc folds an `Either` into a state. It matches on the feature's failure type with an
  exhaustive `switch`, never on a message.

## 7. Data

- A DTO mirrors the wire or storage shape. It has named factories per source shape
  (`fromJson`, `from<Source>Node`) and one `toEntity()`. Entities never know DTOs.
- Each data source has an abstract contract and one or more implementations (remote, local,
  platform, in-memory). An in-memory implementation stands in for a source not yet available
  and is swapped in the feature module or by environment.
- Repository implementations are named `<Name>RepositoryImplementation`, are lazy singletons
  bound to their contract, and own the exception-to-failure mapping.
- Generated files stay where their generator writes them and are never edited; regenerate with
  `dart run build_runner build`.

## 8. UI and state

- One event-driven `Bloc` per screen-sized concern, in `ui/bloc/`, extending the core base bloc
  (which logs changes and transitions). `Cubit` is not used.
- Events and states are `sealed` bases with `final class` cases, in `part` files of the bloc.
  States have value equality: `emit` drops a state equal to the current one.
- Names: events `<Feature><Verb>` (`ForecastRefresh`), states `<Feature><Situation>`
  (`ForecastLoading`, `ForecastReady`, `ForecastUnavailable`). The base state offers initial,
  busy, success and failed markers a feature may implement.
- The bloc exposes intent methods (`refresh()`, `select(id)`) that wrap `add`. Each event handler
  first checks the current state allows the transition, then emits.
- A screen exposes `static Widget builder(BuildContext context)` for the router, creates its bloc
  from the container in a `BlocProvider`, and renders with `BlocBuilder`. Widgets hold no business
  logic and call only bloc intent methods.
- Routes are declared once in `routes/`: a route enum carries each path, and screens are
  referenced only there.

## 9. Dependency injection

- Injectable annotations generate the get_it configuration; `configureDependencies()` in
  `container.dart` applies it. `main.dart` and `background.dart` each call it.
- Handlers and blocs are `@injectable` (a new instance per resolve). Repositories and data
  sources are `@LazySingleton(as: <Contract>)`.
- Constructors take dependencies as named, `required` parameters. No service locator calls
  inside a class.
- A `*_module.dart` (`@module`) exists only for bindings the generator cannot infer (third-party
  types, choosing an in-memory source). Modules, the router, `main.dart` and `background.dart`
  are composition and carry no logic.

## 10. Tests

- `test/` mirrors `lib/`: `lib/forecast/domain/queries/get_forecast.dart` is tested by
  `test/forecast/domain/queries/get_forecast_test.dart`.
- Each layer is tested against doubles of the layer below: handlers with a doubled repository,
  repositories with doubled sources, blocs with a doubled mediator, DTOs against synthetic
  fixtures. The mock library is open (ADR-WGIGIEVF).
- Bloc tests assert the emitted state sequence. Widget tests wrap the widget in one shared
  testable harness that supplies the bloc, localization and navigation.
- Test bodies mark `// given`, `// when`, `// then`. Fixtures, clocks and network follow
  [`test-from-scenarios`](../test-from-scenarios/SKILL.md).
- Composition files (modules, router, `main.dart`, `background.dart`) may be excluded from
  coverage; nothing else.

## 11. Scenarios

- Each scenario in a Feature's `.feature` runs as a Flutter test generated from that file by
  `bdd_widget_test`. Never a hand-written copy of a scenario; never an edit to the generated test.
- A scenario's claim tag becomes its test tag: `flutter test --tags <claim>` runs that claim's
  scenarios.
- `dart_test.yaml` declares `ignore` with `skip`: a planned scenario is skipped, never counted
  as passing.
- Step definitions live under `test/step/`, one function per step text, owned by the owner of
  § 9. A step drives the surface its claim names: a command or query through the mediator for a
  domain claim, the screen for a ui claim.
- Where the generator reads the `.feature` from is open (ADR-MBSLXIGL Q1). No scenario test is
  generated until it is answered.

## 12. Adding a feature

1. Specification in `lib/<feature>/.spec/` first (see `dandy-conventions`).
2. Domain: entities, repository contracts, the sealed failure family, commands and queries with
   handlers.
3. Register each handler with the mediator.
4. Data: DTOs, source contracts and implementations, repository implementation.
5. UI: bloc, events, states, screen with a `builder`, widgets; add the route.
6. Tests mirror each file; scenarios generate from the `.feature`; `flutter analyze` and
   `flutter test` pass.

## Never add

- A Flutter, I/O, transport or platform import in `domain/`.
- A container lookup outside a composition root.
- A catch above a repository implementation.
- A `switch` over a Dartz `Either`, or a whole-library Dartz import.
- A second Either, Result or Option type.
- A `sealed` core failure base.
- `DateTime.now()` in `domain/`.
- A package type in a source contract.
- A package in `pubspec.yaml` that neither the Flutter SDK, an accepted ADR nor a recorded
  technology choice supplies.
- A cqrsz type or call named in a rule before its setup is supplied.
- A hand-written copy of a scenario.
