---
title: "Specification: Allergen list"
description: "Dandy's one list of allergens, species and groups, shipped with the app, and the per-source mapping that resolves each source name to an allergen on the list, or to none"
type: feature
id: "F3"
epic: "0003"
spec_status: approved
status: ready-for-architecture
priority: med
value: 4
risk: 2
rank: 0
scored_by: "organizer"
scored_on: "2026-12-05"
domain: "Allergy profiles"
author: "spec-author"
milestone: null
children: []
depends_on: []
blocks: []
spikes: []
created: "2026-12-05"
updated: "2026-12-20"
github_issue: null
synced_at: null
claim_prefix: "ALG"
---

# Specification: Allergen list

## 1. Business Goal

<!-- last written by: spec-author, 2026-12-20 -->

Each source names allergens its own way (one says `Ragweed`, another `ragweed_pollen`), so a subject's watch list and the day's readings cannot be compared without a shared vocabulary, and the cross-reference falls back to a person doing it by hand (epic `0003` R5, OQ-3). This Feature removes that failure state: Dandy ships one allergen list of species and groups, and resolves every source name, through that source's mapping, to an allergen on the list or to none. Each allergen keeps one id through every app update, and a shipped allergen is retired rather than removed, so a watch list still names its allergens after a rename or a retirement (epic `0003` OQ-6).

## 2. User Needs

<!-- last written by: spec-author, 2026-12-20 -->

| #   | Persona                                  | Need                                                                                | Pain Point Today                                    |
| --- | ---------------------------------------- | ----------------------------------------------------------------------------------- | --------------------------------------------------- |
| 1   | Owner of an allergic, brachycephalic dog | Pick the dog's allergens from one list, by names she recognises                     | Each source uses different names                    |
| 2   | `0003-F1` Subject profiles               | A watch list built only from allergens on the list, still named after an app update | N/A (internal dependency; epic `0003` candidate A)  |
| 3   | `0003-F2` Cross-reference                | A reading and a watch list in the same terms, groups included                       | N/A (internal dependency; epic `0003` candidate B)  |
| 4   | `0002-F1` Location-scoped conditions     | Each source name translated to an allergen on the list                              | N/A (internal dependency; epic `0002` § Boundaries) |

Terms are the glossary's, `.spec/glossary.md`.

## 3. Acceptance Criteria

<!-- last written by: spec-author, 2026-12-20 -->

| ID         | Claim                                                                                                                                                                                      | Source                                           | Status    |
| ---------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------ | --------- |
| ALG-NGAPCE | Given the allergen list, this Feature gives every allergen with one display name.                                                                                                          | epic `0003` R5                                   | Active    |
| ALG-Q1C6SK | Given the shipped allergen list, no two allergens share a display name.                                                                                                                    | epic `0003` R5                                   | Active    |
| ALG-LQN3GJ | Given an allergen on the list, this Feature says whether it is a species or a group.                                                                                                       | epic `0003` OQ-3                                 | Active    |
| ALG-MDZIZD | Given a group on the list, this Feature gives every species in it.                                                                                                                         | epic `0003` OQ-3                                 | Active    |
| ALG-DEZRRG | Given a species on the list, this Feature gives every group it belongs to, or none.                                                                                                        | epic `0003` OQ-3                                 | Active    |
| ALG-TYMHUD | Given a source and that source's name for a species on the list, this Feature resolves the name to that species.                                                                           | epic `0003` R5                                   | Withdrawn |
| ALG-JBZAAS | Given a source and that source's name for a group on the list, this Feature resolves the name to that group.                                                                               | epic `0003` R5                                   | Withdrawn |
| ALG-WYNKEE | Given two sources that name one allergen differently, this Feature resolves both names to the same allergen.                                                                               | epic `0003` R5                                   | Withdrawn |
| ALG-DQFGPE | Given a source and a name no mapping for that source covers, this Feature resolves the name to none.                                                                                       | epic `0003` § Constraints; C-2                   | Active    |
| ALG-050MZB | Given a source name that resolves to none, the result carries the source name.                                                                                                             | epic `0002` § Constraints                        | Active    |
| ALG-UXTXGQ | Given a name mapped for one source, this Feature resolves the same name from a source with no mapping for it to none.                                                                      | C-2                                              | Active    |
| ALG-ME01GP | Given the shipped mappings, no source's mapping lists one source name against two allergens.                                                                                               | epic `0003` candidate C                          | Active    |
| ALG-RYIQQ4 | Given a source `0002-F1` uses and the allergen names that source published as recorded for the app's release, the shipped list maps every one.                                             | epic `0003` R5; QUESTION-CTRI6X                  | Withdrawn |
| ALG-LC8B2Z | Given an allergen on the list, this Feature gives its id.                                                                                                                                  | epic `0003` OQ-6; C-4                            | Active    |
| ALG-7MEJVW | Given the shipped allergen list, no two allergens share an id.                                                                                                                             | C-4                                              | Active    |
| ALG-H2LW69 | Given an allergen on the list, this Feature says whether it is retired.                                                                                                                    | epic `0003` OQ-6; C-5                            | Active    |
| ALG-WELIZZ | Given the shipped mappings, no source name is listed against a retired allergen.                                                                                                           | decision 4ATKFV                                  | Active    |
| ALG-NJU43L | Given the shipped allergen list, no retired allergen is linked to a group or a species.                                                                                                    | decision 4ATKFV                                  | Active    |
| ALG-ZYBBK7 | Given the allergen list recorded for the previous release, every allergen on it is on the shipped list under the same id.                                                                  | C-4, C-5; QUESTION-CTRI6X                        | Active    |
| ALG-MPAOWW | Given the allergen list recorded for the previous release, every allergen on it has the same kind on the shipped list.                                                                     | C-4; QUESTION-CTRI6X                             | Active    |
| ALG-B2D5FU | Given a source and that source's name for a species on the list that is not retired, this Feature resolves the name to that species.                                                       | epic `0003` R5; decision 4ATKFV                  | Active    |
| ALG-OKRYNC | Given a source and that source's name for a group on the list that is not retired, this Feature resolves the name to that group.                                                           | epic `0003` R5; decision 4ATKFV                  | Active    |
| ALG-M1SX9X | Given two sources that name one allergen differently, and that allergen is not retired, this Feature resolves both names to it.                                                            | epic `0003` R5; decision 4ATKFV                  | Active    |
| ALG-CQR0Y8 | Given a source `0002-F1` uses and the allergen names that source published as recorded for the app's release, the shipped list maps every one not recorded as naming a retired allergen.   | epic `0003` R5; decision 4ATKFV; QUESTION-CTRI6X | Active    |
| ALG-XE4UR3 | Given a source `0002-F1` uses and a name that source published, recorded for the app's release as naming a retired allergen, this Feature resolves the name to none.                       | decision 4ATKFV; QUESTION-CTRI6X                 | Active    |
| ALG-UKV1DN | Given the allergen list recorded for the previous release, every allergen retired on it has the same display name on the shipped list.                                                     | decision 4ATKFV; QUESTION-CTRI6X                 | Active    |
| ALG-QY747E | Given a source `0002-F1` uses and a name that source published, recorded for the app's release as naming a retired allergen, the allergen the record names is retired on the shipped list. | decision 4ATKFV; QUESTION-CTRI6X                 | Active    |
| ALG-GFMLO9 | Given the allergen list recorded for the previous release, every allergen on it that is retired on the shipped list has the same display name on both.                                     | decision 4ATKFV; QUESTION-CTRI6X                 | Active    |

## 4. Constraints

<!-- last written by: spec-author, 2026-12-20 -->

| ID  | Constraint                                                                                                                                   | Rules Out                                                                                                                                     |
| --- | -------------------------------------------------------------------------------------------------------------------------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------- |
| C-1 | The allergen list and every mapping ship with the app and change only with an app update (decision BASYVE).                                  | Downloading or refreshing the list remotely; a user adding an allergen.                                                                       |
| C-2 | A source name resolves only through a mapping written for that source, on an exact, case-sensitive match (decision BASYVE).                  | Fuzzy matching; ignoring case or white space; a name mapped for one source applied to another.                                                |
| C-3 | The list names allergens only; it holds nothing about a subject (epic `0003` § Constraints, no health information).                          | Severity, symptoms, or any subject's data on the list.                                                                                        |
| C-4 | An allergen's id is permanent: never reused for another allergen, kept through a rename, and never given a different kind (decision 4ATKFV). | Identifying an allergen by its display name; giving a retired allergen's id to another allergen; turning a species into a group under one id. |
| C-5 | A shipped allergen is never removed: it is retired, and a retired allergen becomes active again only under its own id (decision 4ATKFV).     | Removing a shipped allergen from the list; bringing a retired allergen back under a new id.                                                   |

## 5. Out of Scope

<!-- last written by: spec-author, 2026-12-20 -->

| #   | Item                                                                                    | Exclusion Reason                                                                         |
| --- | --------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------- |
| 1   | Matching a reading to a watch list, including a group reading against a watched species | `0003-F2` Cross-reference; epic `0003` § Constraints                                     |
| 2   | Showing a reading whose source name resolves to none                                    | `0002-F3` Conditions list; epic `0002` § Constraints                                     |
| 3   | Picking allergens for a subject                                                         | `0003-F1` Subject profiles                                                               |
| 4   | Retrieving readings and choosing the sources                                            | `0002-F1` Location-scoped conditions                                                     |
| 5   | Names from anywhere but a source, such as a vet's list                                  | Only sources' names are mapped; a vet's term is picked from the list by its display name |
| 6   | Updating the list without an app update                                                 | C-1                                                                                      |
| 7   | Showing a retired allergen on a watch list as no longer tracked                         | `0003-F1` Subject profiles; epic `0003` OQ-6                                             |

## 6. Concern Separation

<!-- last written by: spec-author, 2026-12-05 -->

Pending: owned by `architect`, written after agreement.

## 7. Technical Design

<!-- last written by: spec-author, 2026-12-05 -->

Pending: owned by `architect`, written after agreement.

## 8. Testing Strategy

<!-- last written by: spec-author, 2026-12-05 -->

Pending: owned by `test-writer`, written after agreement.

## 9. Traceability Matrix

<!-- last written by: spec-author, 2026-12-20 -->

| Claim ID   | Scenario                                                                                 | Test    | Status    |
| ---------- | ---------------------------------------------------------------------------------------- | ------- | --------- |
| ALG-NGAPCE | Every allergen has one display name                                                      | Missing | Missing   |
| ALG-Q1C6SK | No two allergens on the shipped list share a display name                                | Missing | Missing   |
| ALG-LQN3GJ | Every allergen is a species or a group                                                   | Missing | Missing   |
| ALG-MDZIZD | A group gives its species                                                                | Missing | Missing   |
| ALG-DEZRRG | A species gives its groups                                                               | Missing | Missing   |
| ALG-TYMHUD | A source's species name resolves to the species                                          | —       | Withdrawn |
| ALG-JBZAAS | A source's group name resolves to the group                                              | —       | Withdrawn |
| ALG-WYNKEE | Two sources' names for one allergen resolve to the same one                              | —       | Withdrawn |
| ALG-DQFGPE | An unmapped source name resolves to none                                                 | Missing | Missing   |
| ALG-050MZB | An unresolved source name is carried in the result                                       | Missing | Missing   |
| ALG-UXTXGQ | A name mapped for one source does not resolve for another                                | Missing | Missing   |
| ALG-ME01GP | No source's mapping lists one name against two allergens                                 | Missing | Missing   |
| ALG-RYIQQ4 | Every recorded name of a source Dandy uses is mapped                                     | —       | Withdrawn |
| ALG-LC8B2Z | Every allergen has an id                                                                 | Missing | Missing   |
| ALG-7MEJVW | No two allergens on the shipped list share an id                                         | Missing | Missing   |
| ALG-H2LW69 | An allergen says whether it is retired                                                   | Missing | Missing   |
| ALG-WELIZZ | No shipped mapping lists a name against a retired allergen                               | Missing | Missing   |
| ALG-NJU43L | No retired allergen on the shipped list is linked to a group or a species                | Missing | Missing   |
| ALG-ZYBBK7 | Every allergen of the previous release keeps its id                                      | Missing | Missing   |
| ALG-MPAOWW | Every allergen of the previous release keeps its kind                                    | Missing | Missing   |
| ALG-B2D5FU | A source's species name resolves to the species                                          | Missing | Missing   |
| ALG-OKRYNC | A source's group name resolves to the group                                              | Missing | Missing   |
| ALG-M1SX9X | Two sources' names for one allergen resolve to the same one                              | Missing | Missing   |
| ALG-CQR0Y8 | Every recorded name of a source Dandy uses is mapped, unless it names a retired allergen | Missing | Missing   |
| ALG-XE4UR3 | A recorded name of a retired allergen resolves to none                                   | Missing | Missing   |
| ALG-UKV1DN | Every allergen retired in the previous release keeps its display name                    | Missing | Missing   |
| ALG-QY747E | A name recorded as naming a retired allergen names one retired on the shipped list       | Missing | Missing   |
| ALG-GFMLO9 | An allergen retired on the shipped list keeps its previous display name                  | Missing | Missing   |

## 10. Lessons / Spec Deltas

<!-- last written by: spec-author, 2026-12-20 -->

| Trigger                                                                                                           | Change                                                                                                                                                                                                                                        | Affected IDs                                                                                                                                                                                                                                    |
| ----------------------------------------------------------------------------------------------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Agreement review, 2026-12-05                                                                                      | Split one-name, unique-name and kind; split resolve-to-none and carried name; added the shipped-mapping claim; exact match in C-2; cross-Feature calls moved to the epics                                                                     | ALG-NGAPCE, ALG-Q1C6SK, ALG-LQN3GJ, ALG-DQFGPE, ALG-050MZB, ALG-RYIQQ4, C-2                                                                                                                                                                     |
| Agreement re-review of `cd0e708`, 2026-12-05                                                                      | Tied the shipped-mapping claim to the names recorded for a release; added at most one allergen per source name                                                                                                                                | ALG-RYIQQ4, ALG-ME01GP                                                                                                                                                                                                                          |
| Delta re-review of `ea985f3`, 2026-12-05                                                                          | ALG-ME01GP checks the shipped mapping data, not resolution, so a duplicate entry cannot hide behind the first match                                                                                                                           | ALG-ME01GP                                                                                                                                                                                                                                      |
| Epic `0003` OQ-6, 2026-12-20 (QUESTION-QHMM28)                                                                    | Permanent allergen ids and retirement in place of removal: added claims, C-4, § 5 row 7; amended § 1, § 2 row 2, C-1; retired "Cedar" added to the scenario Background                                                                        | ALG-LC8B2Z, ALG-7MEJVW, ALG-H2LW69, ALG-WELIZZ, ALG-NJU43L, ALG-ZYBBK7, ALG-MPAOWW, ALG-NGAPCE, ALG-LQN3GJ, ALG-MDZIZD, ALG-DEZRRG, C-1, C-4, QUESTION-CTRI6X                                                                                   |
| Delta review of `4c9ee8b`, 2026-12-20; owner, 2026-12-20: a retired allergen may become active again under its id | Name resolution and the recorded-name check spare retired allergens; a retired allergen keeps its display name; retire-not-remove split from C-1 into C-5; both link directions checked for retired allergens                                 | ALG-TYMHUD, ALG-JBZAAS, ALG-WYNKEE, ALG-RYIQQ4, ALG-B2D5FU, ALG-OKRYNC, ALG-M1SX9X, ALG-CQR0Y8, ALG-XE4UR3, ALG-UKV1DN, ALG-NJU43L, ALG-Q1C6SK, ALG-7MEJVW, ALG-DQFGPE, ALG-H2LW69, ALG-ZYBBK7, C-1, C-4, C-5, QUESTION-CTRI6X, QUESTION-LH4FFV |
| Delta re-review of `10659b0`, 2026-12-20                                                                          | A name recorded as naming a retired allergen must name one retired on the shipped list; an allergen retired in the shipped release keeps its previous display name; QUESTION-LH4FFV blocks every claim resting on the species-and-group split | ALG-QY747E, ALG-GFMLO9, QUESTION-CTRI6X, QUESTION-LH4FFV, QUESTION-QHMM28                                                                                                                                                                       |

## 11. Open Questions

<!-- last written by: spec-author, 2026-12-20 -->

| ID              | Question                                                                                                                                                                                                                                                                                                                                                            | Blocks                                                                             | Resolution                                                                                                                                                               |
| --------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| QUESTION-CTRI6X | Which species and groups does the first list hold, and which sources' names does it map? Where is each source's published name list recorded for a release, with each name of a retired allergen marked with the allergen it names, and where is the list shipped in each release recorded for comparison with the next? It waits on the sources `0002-F1` chooses. | ALG-CQR0Y8, ALG-XE4UR3, ALG-QY747E, ALG-ZYBBK7, ALG-MPAOWW, ALG-UKV1DN, ALG-GFMLO9 | Open                                                                                                                                                                     |
| QUESTION-LH4FFV | Does a species-and-group list survive design (epic `0003` OQ-3 left it provisional)? A change returns here as a requirement finding.                                                                                                                                                                                                                                | ALG-LQN3GJ, ALG-MDZIZD, ALG-DEZRRG, ALG-OKRYNC, ALG-NJU43L, ALG-MPAOWW             | Open                                                                                                                                                                     |
| QUESTION-QHMM28 | Epic `0003` OQ-6 (owner, 2026-12-20) requires each allergen to keep a stable id across releases and a retired allergen to stay identifiable. Which claims, and what change to C-1, carry that here? Needs `spec-author` and a delta re-review.                                                                                                                      | ALG-NGAPCE, ALG-Q1C6SK, C-1                                                        | Resolved 2026-12-20 by the owner in `/spec` discovery and the delta review of `4c9ee8b`: decision 4ATKFV, with the claims, constraints and withdrawals under its Affects |

## 12. Sign-off

<!-- last written by: spec-author, 2026-12-20 -->

| Section                                | Status | Reviewer      | Note                                                                                                                               |
| -------------------------------------- | ------ | ------------- | ---------------------------------------------------------------------------------------------------------------------------------- |
| 1; 2 row 2; 5 row 7                    | 🟢     | spec-reviewer | Delta review of `4c9ee8b`, 2026-12-20: approved; unchanged since                                                                   |
| 2 rows 1, 3, 4; 4 C-2, C-3; 5 rows 1-6 | 🟢     | spec-reviewer | Agreement review approved at `cd0e708`, 2026-12-05; unchanged since                                                                |
| 4 C-1, C-4, C-5; glossary              | 🟢     | spec-reviewer | Delta re-review of `10659b0` (baseline `4c9ee8b`), 2026-12-20: approved, with epic `0003` OQ-6 row and constraint; unchanged since |
| 3; scenarios; decision 4ATKFV          | 🟢     | spec-reviewer | Delta re-review of `d02dc90` (baseline `10659b0`), 2026-12-20: approved, no findings; unchanged since                              |

### History

| Section                       | Status | Reviewer      | Note                                                                                                               |
| ----------------------------- | ------ | ------------- | ------------------------------------------------------------------------------------------------------------------ |
| 3; scenarios; decision 4ATKFV | 🔴     | spec-reviewer | Delta re-review of `10659b0` (baseline `4c9ee8b`), 2026-12-20: blocked (N1 major; N2, N3, N5 minor)                |
| 4 C-1, C-4; glossary          | 🟢     | spec-reviewer | Delta review of `4c9ee8b`, 2026-12-20: approved; superseded by the `10659b0` amendment and verdict                 |
| 3; scenarios; decision 4ATKFV | 🔴     | spec-reviewer | Delta review of `4c9ee8b`, 2026-12-20: blocked (1 blocking, 3 major, 9 minor, 1 suggestion)                        |
| 3, scenarios                  | 🟢     | spec-reviewer | Agreement re-review approved at `d7c7261`, 2026-12-05; superseded by the OQ-6 amendment                            |
| 1, 2, 4, 5                    | 🟢     | spec-reviewer | Agreement review approved at `cd0e708`, 2026-12-05; rows unchanged since stay current above                        |
| 3, scenarios                  | 🟢     | spec-reviewer | Delta re-review of `ea985f3`, 2026-12-05: approved; one minor (ALG-ME01GP checks resolution, not the mapping data) |
| 1-5, scenarios                | 🟢     | spec-reviewer | Agreement re-review of `cd0e708`, 2026-12-05: approved, eight minors to fix or record                              |
| 1, 2                          | 🟢     | spec-reviewer | Agreement review of the uncommitted tree at `11957a3`, 2026-12-05: approved with minors                            |
| 3, 4, 5, scenarios            | 🔴     | spec-reviewer | Agreement review of the uncommitted tree at `11957a3`, 2026-12-05: changes requested (1 blocking, 5 major)         |

## Tasks

Cut 2026-12-05 by `/groom`; regroomed 2026-12-20 after the epic `0003` OQ-6 amendment. Delivery state lives in Feature item `0004`.

| Item   | Type | Title                                                 | Claims                                                                                                                                                                       | Depends on                   |
| ------ | ---- | ----------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------- |
| `0005` | task | List of species and groups, with ids, retirement and lookups | ALG-NGAPCE, ALG-LQN3GJ, ALG-MDZIZD, ALG-DEZRRG, ALG-LC8B2Z, ALG-H2LW69                                                                                                | —                            |
| `0006` | task | Per-source name resolution                            | ALG-B2D5FU, ALG-OKRYNC, ALG-M1SX9X, ALG-DQFGPE, ALG-050MZB, ALG-UXTXGQ                                                                                                       | `0005`                       |
| `0007` | task | Shipped list content, mappings and release continuity | ALG-Q1C6SK, ALG-7MEJVW, ALG-ME01GP, ALG-WELIZZ, ALG-NJU43L, ALG-CQR0Y8, ALG-XE4UR3, ALG-QY747E, ALG-ZYBBK7, ALG-MPAOWW, ALG-UKV1DN, ALG-GFMLO9                                 | `0005`, `0006`; spike `0008` |

## Scoring

| Field | Value | Basis                                                                                                                                                                  |
| ----- | ----- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| value | 4     | Every `0003` Feature and `0002-F1` resolve names through this list; stable ids keep every watch list valid across updates. Unchanged by the 2026-12-20 amendment       |
| risk  | 2     | Pure data shipped with the app, no network; provisional until design. The amendment's unknowns (previous-release record, source names) are scored on task `0007`, risk 4 |
