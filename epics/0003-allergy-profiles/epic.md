---
title: "Epic 0003: allergy profiles"
description: "A kept list of each household subject's known allergens and breathing sensitivity, cross-referenced against the live conditions epic 0002 retrieves"
id: "0003"
type: epic
status: needs-decomposition
priority: med
milestone: null
children: ["0003-F3"]
created: "2026-12-05"
updated: "2026-12-05"
github_issue: null
---

# Epic 0003: allergy profiles

## Summary

Dandy keeps a list of what each subject in the household is sensitive to (the
dog's known allergens and breathing sensitivity, and each person's) and
cross-references it against the live conditions epic `0002` retrieves, so the
user is told what matters to them rather than handed a list to compare by
hand. Epic `0002` owns the conditions and their delivery; this epic owns the
profiles and the match.

The need was decided by the repository owner on 2026-12-05, in discovery
driven by `prompts/grooming-initial.prompt.md`. This file is the record of that
decision. Nothing here is designed. The cut is confirmed (OQ-4), each Feature's
id is reserved in "Features", and `0003-F3` is specified.

## Business Value

**The problem.** The primary user knows the dog's allergies from the vet and
compares them every morning, by hand, against whatever list of high allergens
she found. The comparison is the step that decides whether to act, and it is
done from memory.

**The solved state.** Each subject's sensitivities are recorded once, and the
day's conditions come back already matched: which high allergen or poor air
reading affects which subject.

| Persona                                   | Standing  | Goal                                                       |
| ----------------------------------------- | --------- | ---------------------------------------------------------- |
| Owner of an allergic, brachycephalic dog  | Primary   | Record the dog's allergens once; see only what affects it  |
| Household member with their own allergies | Secondary | The same, for themselves                                   |
| Pet owner on a later public release       | Future    | Nothing built for them now; no choice may block it         |

| Pain                            | Cost                                                  |
| ------------------------------- | ----------------------------------------------------- |
| Cross-reference is done by hand | Every morning, from memory, against an unmatched list |
| Sensitivities live nowhere      | The vet's list is not where the conditions are read   |

## Success criteria

| #  | Criterion                                                                                       | Tier |
| -- | ----------------------------------------------------------------------------------------------- | ---- |
| R1 | A subject (a pet or a person) is recorded with the allergens it is sensitive to                  | Must |
| R2 | A subject records a breathing rating on a three-step scale from good to bad                       | Must |
| R3 | The day's conditions are cross-referenced against every subject, naming each match and its subject | Must |
| R4 | A subject's list can be changed, and the next cross-reference uses the change                    | Must |
| R5 | Dandy keeps one allergen list, of species and groups, mapped to the names each source uses        | Must |

## Features

The cut was confirmed by the owner on 2026-12-05 (OQ-4), with Dandy's allergen
list (OQ-3) as a Feature of its own. Each Feature id is reserved; it joins
`children` when its specification is written.

| Candidate | Feature id          | Name             | Invariant it carries                                                          | Serves     |
| --------- | ------------------- | ---------------- | ----------------------------------------------------------------------------- | ---------- |
| A         | `0003-F1`, reserved | Subject profiles | A watch list holds only allergens from Dandy's allergen list                  | R1, R2, R4 |
| B         | `0003-F2`, reserved | Cross-reference  | A match is a function of one profile and one set of conditions, nothing else  | R3         |
| C         | `0003-F3`, specified 2026-12-05 at `lib/allergens/.spec/` | Allergen list    | Every source name resolves, through that source's mapping, to one allergen on the list or to none | R5   |

## Constraints

| Constraint                                                     | Source            | What it rules out                                           |
| -------------------------------------------------------------- | ----------------- | ----------------------------------------------------------- |
| Subjects are pets and people                                   | Owner, 2026-12-05 | A model that assumes one dog                                |
| The first release holds one subject; the model admits any number | Owner, 2026-12-05 (OQ-1) | A model that assumes one subject; a fixed cap on subjects |
| An allergen on a watch list is picked from Dandy's own allergen list, which maps to every source's names | Owner, 2026-12-05 (OQ-3) | Free-text allergens; a watch list in one source's names; a match that depends on which source reported |
| A watched group matches a reading for any species in it; a group reading is a possible match for a watched species in that group, marked as coming from the group reading | Owner, 2026-12-05 (OQ-3; `0003-F3` discovery) | A group reading treated as a plain match for a species, or as no match; a watched group missing a species reading |
| A source name that resolves to no allergen is never matched | Owner, 2026-12-05 (`0003-F3` discovery) | Matching on a source name the allergen list does not map |
| No protected health information: a profile holds only preferences (allergens to watch, a breathing rating), kept on the device | Owner, 2026-12-05 (`0002` OQ-3) | Diagnoses, conditions, medications, medical or vet records; a profile stored off the device |
| The household comes first; a public release must stay possible | Owner, 2026-12-05 | Accounts or multi-tenancy in this epic; a choice that rules out a store release |
| The conditions come from epic `0002`                           | Owner, 2026-12-05 | A second retrieval of conditions owned here                 |

## Boundaries

| Concern                                                | Owner        |
| ------------------------------------------------------ | ------------ |
| Retrieving, notifying and listing conditions           | Epic `0002`  |
| Naming an allergen and mapping it to each source        | This epic, `0003-F3`; `0002-F1` reads it |
| Showing matches first in the morning update            | Epic `0002`, which reads this epic's match result (`0002` OQ-6) |

## Open questions

| ID   | Question                                                                                          | Blocks | Resolution |
| ---- | ------------------------------------------------------------------------------------------------- | ------ | ---------- |
| OQ-1 | How many subjects in the first release?                                                            | A      | Resolved 2026-12-05 by the owner: the first release holds one subject; the model sets no limit, so more follow without a change to it |
| OQ-2 | Do profiles stay on one device, or sync between household phones?                                  | A      | Resolved 2026-12-05 by the owner: kept on the device, under the no-health-information constraint |
| OQ-3 | Is an allergen chosen from the sources' vocabulary, or typed freely? Sources name allergens differently | A, B | Resolved 2026-12-05 by the owner: picked from Dandy's own allergen list, mapped to every source's names. The list holds species and groups, a group matching any species in it; the granularity is provisional and is re-evaluated in design |
| OQ-5 | Per-subject thresholds: a subject sets its own level for "high" per allergen. Deferred by the owner 2026-12-05 (`0002` OQ-2): which release takes it? | — | Open. Deferred 2026-12-05 by the owner to future grooming or design: no software or release exists yet to schedule it against |
| OQ-4 | Is the candidate cut A and B confirmed?                                                             | All    | Resolved 2026-12-05 by the owner: confirmed, with the allergen list as candidate C; ids `0003-F1` to `0003-F3` reserved |
