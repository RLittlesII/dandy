---
title: "Epic 0002: daily updates"
description: "Allergen and air quality conditions for the device's location, delivered as a morning notification, browsable afterwards, and refreshed when sources report intraday change"
id: "0002"
type: epic
status: needs-decomposition
priority: med
milestone: null
children: []
created: "2026-12-05"
updated: "2026-12-05"
github_issue: null
---

# Epic 0002: daily updates

## Summary

Dandy gets the day's environmental conditions to the household without anyone
going to look for them: allergen levels and air quality for the device's
location, as a notification each morning, browsable for the rest of the day,
and refreshed when a source reports a change. Epic `0003` owns who is
sensitive to what and the cross-reference against these conditions; this epic
owns the conditions themselves and their delivery.

The need was decided by the repository owner on 2026-12-05, in discovery
driven by `prompts/grooming-initial.prompt.md`. This file is the record of that
decision. Nothing here is designed, no data source is chosen and no Feature
specification exists. Resolved 2026-12-05 by the owner: the cut is confirmed
(OQ-7), and each Feature's id is reserved in "Features".

## Business Value

**The problem.** Each morning the primary user opens sites or apps by hand to
find allergen levels and air quality. A bad day is learned only after the dog
reacts, too late to change walks, medication or time indoors. A morning
reading goes stale: a later spike or a dust plume (Saharan dust crossing the
Atlantic) is missed.

**The solved state.** The day's conditions arrive unasked each morning, stay
browsable, and change in front of the user when the sources change, so the
household acts before exposure.

Who it is for. Where two of them want different things, the primary persona's
need wins.

| Persona                                     | Standing  | Goal                                                                 |
| ------------------------------------------- | --------- | -------------------------------------------------------------------- |
| Owner of an allergic, brachycephalic dog    | Primary   | Know each morning, without looking, whether today is a bad day       |
| Household member with their own allergies   | Secondary | The same answer for their own allergens and breathing                |
| Pet owner on a later public release         | Future    | Nothing built for them now; no choice here may block a store release |

What it costs them today:

| Pain                        | Cost                                                              |
| --------------------------- | ----------------------------------------------------------------- |
| Checking takes effort       | Several sources opened by hand every morning                      |
| Bad days are missed         | Learned from the dog's reaction, not in advance                   |
| Action comes too late       | Walks, medication and indoor time are not adjusted before exposure |
| Intraday change is unseen   | The morning reading is the only reading                           |

## Success criteria

| #  | Criterion                                                                                          | Tier  |
| -- | -------------------------------------------------------------------------------------------------- | ----- |
| R1 | Allergen levels and air quality are retrieved for the device's location with no manual lookup       | Must  |
| R2 | A notification arrives each morning leading with each subject's matches, then the day's other high allergens and breathing conditions | Must  |
| R3 | The full allergen list and air quality remain browsable after the notification                      | Must  |
| R4 | Breathing conditions are overall AQI, dust, aerosol optical depth and ozone on its own, not pollen alone | Must  |
| R5 | When a source reports a change during the day, the change shows in the app, and a notification is sent when the change crosses a subject's threshold, rising or falling back (all-clear) | Should |
| R6 | When the conditions cannot be fetched at the morning time, a notification says so, and the update is sent once they can be | Must |

## Features

The cut was confirmed by the owner on 2026-12-05 (OQ-7), with the failed fetch
split out of the morning update. Each Feature id is reserved; it joins
`children` when its specification is written. Each Feature owns the user
settings for its own behaviour; there is no settings Feature.

| Candidate | Feature id         | Name                       | Invariant it carries                                                                     | Settings it owns                         | Serves |
| --------- | ------------------ | -------------------------- | ---------------------------------------------------------------------------------------- | ---------------------------------------- | ------ |
| A         | `0002-F1`, reserved | Location-scoped conditions | Conditions are always for one location and one time, with their source named            | None                                     | R1, R4 |
| B         | `0002-F2`, reserved | Morning update             | One update per morning, built from the latest conditions                                 | Morning time; quiet hours (OQ-12)        | R2     |
| C         | `0002-F3`, reserved | Conditions list            | Every condition retrieved is browsable, not only those the notification named           | None                                     | R3     |
| D         | `0002-F4`, reserved | Intraday changes           | A change is reported against the reading it replaces; only a threshold crossing notifies | Intraday notifications off | R5     |
| E         | `0002-F5`, reserved | Unavailable conditions     | An unavailable notice never replaces the update; the update follows once conditions are fetched | None                              | R6     |

## Constraints

| Constraint                                                     | Source        | What it rules out                                        |
| -------------------------------------------------------------- | ------------- | -------------------------------------------------------- |
| Flutter app on iOS and Android                                 | `README.md`   | A web-only or single-platform client                     |
| Conditions are scoped to the device's location                 | `README.md`   | A location typed or picked by the user as the only input |
| The household's US location comes first; every condition must also be obtainable outside the US | Owner, 2026-12-05 (OQ-1) | A condition whose only source is US-only (AirNow); a US-only source is admissible only beside one that is not |
| An allergen is "high" by the source's own category, kept with the reading | Owner, 2026-12-05 (OQ-2) | A level computed by Dandy for allergens now; discarding the source's category or raw value, which a later per-subject threshold needs |
| A reading whose source name resolves to no allergen is still shown in the conditions list, under the source name | Owner, 2026-12-05 (`0003-F3` discovery) | Dropping a reading Dandy cannot name |
| A breathing condition is called out against each subject's own threshold, derived from that subject's breathing rating in epic `0003` | Owner, 2026-12-05 (OQ-3) | One breathing threshold for the whole household; a breathing threshold taken from the source's category alone |
| A worse breathing rating never alerts later than a better one; the breakpoints on each measure's scale are chosen in design and recorded in a decision | Owner, 2026-12-05 (OQ-8) | A rating that alerts later as breathing worsens; breakpoints chosen without a decision record |
| Dust and aerosol optical depth never trigger a breathing alert on their own; they add early-warning context (a plume arriving) when AQI or ozone crosses a threshold | Owner, 2026-12-05 (OQ-8) | A dust or aerosol optical depth alert with AQI and ozone under threshold; Dandy-defined dust or AOD bands |
| The morning time is the user's choice, asked at setup with no default | Owner, 2026-12-05 (OQ-4, OQ-9) | A fixed time; a default time; an update timed only by when a source publishes; a first update before the time is chosen |
| After a failed fetch, retrying continues until the next morning time; the late update is sent when conditions arrive, never in quiet hours | Owner, 2026-12-05 (OQ-9) | Giving up on the day's update before the next morning; a late update sent in quiet hours |
| Quiet hours run from a start the user sets to the morning time; a threshold crossing inside them is covered by the morning update, not notified | Owner, 2026-12-05 (OQ-10) | A separate quiet-hours end time; a held notification sent when quiet hours end |
| A reading hovering at a threshold does not notify repeatedly; the mechanism is chosen in design and recorded in a decision | Owner, 2026-12-05 (OQ-11) | A notification for every bounce across a threshold; a mechanism chosen without a decision record |
| The morning update names every subject with a match; its wording and how it stays readable with many subjects are decided in design | Owner, 2026-12-05 (`0003` OQ-1) | Dropping a subject with a match from the update; wording fixed before design |
| An intraday notification is sent only for a threshold crossing, never in quiet hours, and the user can turn intraday notifications off without losing the morning update | Owner, 2026-12-05 (OQ-5) | A notification for every change; intraday notifications that cannot be silenced; a quiet-hours change notified overnight |
| The household comes first; a public release must stay possible | Owner, 2026-12-05 | Accounts, multi-tenancy or store work in this epic; a choice that rules out a store release |

## Boundaries

| Concern                                              | Owner         |
| ---------------------------------------------------- | ------------- |
| Who is sensitive to what (profiles)                  | Epic `0003`   |
| Which conditions match a profile                     | Epic `0003`   |
| Dandy's allergen names and their mapping to each source | `0003-F3`; `0002-F1` reads it |
| Showing matches first in the morning update: wording and order | This epic, candidate B, reading epic `0003`'s match result (OQ-6) |

## Open questions

| ID   | Question                                                                                                 | Blocks       | Resolution |
| ---- | -------------------------------------------------------------------------------------------------------- | ------------ | ---------- |
| OQ-1 | Is the service area the US only, or global? It decides which sources are admissible (AirNow is US-only)  | A            | Resolved 2026-12-05 by the owner: US first, with no US-only lock-in; see the constraint it adds |
| OQ-2 | Is "high" the source's own scale, or a threshold set per subject?                                        | B, C         | Resolved 2026-12-05 by the owner: the source's own category decides "high"; a per-subject threshold is a later Feature of epic `0003`, and nothing here may rule it out |
| OQ-3 | Which air quality measures make a breathing condition for a short-nosed dog (AQI, dust, aerosol optical depth), and do people share the threshold? | A, B | Resolved 2026-12-05 by the owner: overall AQI, dust, aerosol optical depth and ozone on its own (R4); no shared threshold, each subject's comes from its breathing rating (constraint above) |
| OQ-4 | Is the morning time fixed or chosen by the user?                                                         | B            | Resolved 2026-12-05 by the owner: the user chooses, from a default; on a failed fetch, notify that the conditions are unavailable, then retry and send the update once they are (R6). Amended 2026-12-05 by OQ-9: no default; the time is asked at setup |
| OQ-5 | Does an intraday change notify, or only show in the app?                                                  | D            | Resolved 2026-12-05 by the owner: every change shows in the app; a notification only when it crosses a subject's threshold, the user can turn these off, and none is sent in quiet hours (R5) |
| OQ-6 | Does the morning update lead with epic `0003`'s matches, and which epic owns that ordering?               | B            | Resolved 2026-12-05 by the owner: matches first, per subject, then the other high conditions (R2); epic `0003` produces the matches, this epic presents them |
| OQ-7 | Is the candidate cut A to D confirmed?                                                                    | All          | Resolved 2026-12-05 by the owner: confirmed with R6 split out of B as candidate E; each Feature owns its own settings; ids `0002-F1` to `0002-F5` reserved |
| OQ-8 | How does a subject's breathing rating map to a threshold on each measure's scale (AQI category, dust and aerosol optical depth values, ozone)? | B | Resolved 2026-12-05 by the owner: a worse rating alerts no later than a better one, with breakpoints on AQI and ozone left to design; dust and aerosol optical depth are early-warning context only; the rating has three steps (`0003` R2) |
| OQ-9 | What is the default morning time, and does a retry give up at some point in the day?                     | B, E         | Resolved 2026-12-05 by the owner: no default, the time is asked at setup; retrying continues until the next morning time, and a late update waits out quiet hours |
| OQ-10 | What are the quiet hours: a fixed window, or set by the user? Is a change held in quiet hours sent with the next morning update? | D | Resolved 2026-12-05 by the owner: the user sets only the start; quiet hours end at the morning time. A threshold crossing in quiet hours sends nothing of its own; the morning update covers it |
| OQ-11 | Does a change back below a threshold (conditions improving) notify, or only a rise above it? | D | Resolved 2026-12-05 by the owner: both notify; a drop back below a threshold crossed today sends an all-clear (R5). A reading hovering at a threshold must not notify repeatedly; the mechanism is left to design, the owner's initial thought being a debounce |
| OQ-12 | Which Feature owns the quiet-hours setting: `0002-F4`, which `0002-F5` reads, or `0002-F2`, beside the morning time where quiet hours end? | B, D, E | Resolved 2026-12-05 by the owner: `0002-F2` owns it beside the morning time; `0002-F4` and `0002-F5` read it |
