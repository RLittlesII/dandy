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
updated: "2026-12-20"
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
| R7 | The readings of each of the last 14 Dandy days stay browsable by day | Should |

## Features

The cut was confirmed by the owner on 2026-12-05 (OQ-7), with the failed fetch
split out of the morning update. Candidate F was added by the owner on 2026-12-20 (OQ-26). Each Feature id is reserved; it joins
`children` when its specification is written. Each Feature owns the user
settings for its own behaviour; there is no settings Feature.

| Candidate | Feature id         | Name                       | Invariant it carries                                                                     | Settings it owns                         | Serves |
| --------- | ------------------ | -------------------------- | ---------------------------------------------------------------------------------------- | ---------------------------------------- | ------ |
| A         | `0002-F1`, reserved | Location-scoped conditions | Conditions are always for one location and one time, with their source named            | None                                     | R1, R4 |
| B         | `0002-F2`, reserved | Morning update             | One update per morning, built from the latest conditions                                 | Morning time; quiet hours (OQ-12)        | R2     |
| C         | `0002-F3`, reserved | Conditions list            | Every condition retrieved is browsable, not only those the notification named           | None                                     | R3     |
| D         | `0002-F4`, reserved | Intraday changes           | A change is reported against the reading it replaces; only a threshold crossing notifies | Intraday notifications off | R5     |
| E         | `0002-F5`, reserved | Unavailable conditions     | An unavailable notice never replaces the update; the update follows once conditions are fetched | None                              | R6     |
| F         | `0002-F6`, reserved | Reading history            | Only the last 14 Dandy days are kept, each browsable as it was read                       | None                                     | R7     |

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
| A Dandy server wakes the device by push on the morning schedule, for the retry and for intraday checks; the device fetches, matches and words the notification, and no profile data reaches the server | Owner, 2026-12-20 (OQ-13) | Delivery left to the operating system's background scheduling alone, which can run late or skip; a server that matches profiles or writes the notification |
| No source key ships in the app; the device reaches a keyed source through a Dandy proxy that adds the key, sees the request's location and stores none of it | Owner, 2026-12-20 (OQ-14) | A key embedded in the app; a proxy that logs or keeps locations |
| Location is read only while the app is in use and saved each time; a fetch while the app is closed uses the last location saved; with no location saved or permission denied, nothing is fetched and the app says why | Owner, 2026-12-20 (OQ-15) | Background (always) location permission; a typed fallback location; conditions for a guessed location |
| When sources disagree on one condition, the worst reading decides "high" and threshold crossings; every source's reading stays in the list with its source named | Owner, 2026-12-20 (OQ-16) | Averaging or ranking sources; hiding a source's reading; a high reading ignored because another source reads lower |
| The morning time is wall-clock time in the device's current time zone, following travel and daylight saving; a Dandy day runs from one morning time to the next, and "today" means that day | Owner, 2026-12-20 (OQ-17) | A time pinned to a home zone; a day that ends at midnight |
| Without notification permission, every condition, match and change still shows in the app, and the app shows that notifications are off with a way to the system settings | Owner, 2026-12-20 (OQ-18) | Setup that cannot finish without permission; notifications turned off without the app saying so |
| The morning update is built from each source's forecast for the day; an intraday change compares current readings or updated forecasts with those they replace; every reading says whether it is a forecast or current | Owner, 2026-12-20 (OQ-19) | A morning update from the reading at the morning time alone; a reading shown without saying which it is |
| A reading from before the current Dandy day stays in the list, marked as not today's | Owner, 2026-12-20 (OQ-21) | Hiding an old reading; an old reading shown as today's; a staleness age in hours |
| A source is checked no more often than it updates and always inside its free tier | Owner, 2026-12-20 (OQ-20) | Polling faster than a source publishes; a paid source plan; a source whose free tier cannot cover the household |
| The device caches each reading until its source next updates and makes no call for it meanwhile; nothing is cached at the proxy | Owner, 2026-12-20 (OQ-22) | A fetch for a reading still current on the device; a server-side cache of readings or locations |
| The server holds, per device, only its push token, morning time, time zone and quiet-hours start, sent by the device when one changes; no location, profile or account | Owner, 2026-12-20 (OQ-23) | Locations, profiles or accounts on the server; a wake schedule the device cannot update |
| The morning update is sent every morning; on a day with no match and nothing high it says so | Owner, 2026-12-20 (OQ-24) | A morning with no update when conditions were fetched; silence standing for all clear |
| Crash reports leave the device only after the user opts in, and carry no location, profile or identifier; there are no usage analytics | Owner, 2026-12-20 (OQ-25) | Telemetry on by default; usage analytics; a crash report carrying a location, a profile or an identifier |
| Past readings are kept on the device for the last 14 Dandy days and then dropped | Owner, 2026-12-20 (OQ-26) | History kept off the device; history kept indefinitely |
| The household comes first; a public release must stay possible | Owner, 2026-12-05 | Accounts, multi-tenancy or store work in this epic; a choice that rules out a store release |

## Boundaries

| Concern                                              | Owner         |
| ---------------------------------------------------- | ------------- |
| Who is sensitive to what (profiles)                  | Epic `0003`   |
| Which conditions match a profile                     | Epic `0003`   |
| Dandy's allergen names and their mapping to each source | `0003-F3`; `0002-F1` reads it |
| Showing matches first in the morning update: wording and order | This epic, candidate B, reading epic `0003`'s match result (OQ-6) |
| Waking the device by push on the morning schedule, for the retry and intraday checks (OQ-13, OQ-23) | Epic `0012` |
| The proxy that adds source keys to the device's requests (OQ-14, OQ-22) | Epic `0012` |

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
| OQ-13 | Must the morning update, the retry (R6) and intraday checks (R5) run while the app is closed, at the time chosen? iOS and Android throttle background work on the device, so a guaranteed time needs a server-sent push; is a Dandy-run server admissible, and what may it hold given profiles stay on the device (`0003` OQ-2)? | B, D, E | Resolved 2026-12-20 by the owner: a Dandy server wakes the device on schedule by push; matching and the notification's wording stay on the device, so profiles never leave it (constraint above). Rejected: device-only best effort, and a server that matches and sends the notification |
| OQ-14 | Where do source API keys live: in the shipped app, where they can be extracted, or behind a server? Depends on OQ-13 and the sources spike `0008` picks | A | Resolved 2026-12-20 by the owner: keys stay on the server; the device fetches through a Dandy proxy that adds the key and stores nothing it relays (constraint above). Rejected: keys shipped in the app, extractable and swapped only by an update; keyless sources only, which narrows spike `0008` |
| OQ-15 | What happens when the device's location is unavailable: permission denied, location services off, or no fix at the morning time? Is location read in the background, or the last known location used? Does the server fetch conditions itself, and so hold the device's location (OQ-13)? | A, B, E | Resolved 2026-12-20 by the owner: only while-using permission; the location is saved each time the app is open and the morning fetch uses the last one saved; with permission denied or no location ever saved, nothing is fetched and the app says why. The server never fetches on its own (OQ-14) (constraint above). Rejected: always permission, for its prompt, store review and battery; a typed fallback location, which goes stale on travel |
| OQ-16 | When two sources report the same allergen or air measure with different levels or categories, which reading is shown, and which decides "high" (OQ-2) or a threshold crossing? | A, B, C, D | Resolved 2026-12-20 by the owner: the worst reading wins; a condition is high, or over a threshold, when any source's reading puts it there, and the list shows every source's reading, each with its source named (constraint above). Rejected: one ranked source per condition, which ignores a high reading from another source; deciding only where sources agree, which misses a real high day |
| OQ-17 | Is the morning time wall-clock time in the device's current time zone (so it follows travel and daylight saving), and where does "today" end for an all-clear (OQ-11)? | B, D | Resolved 2026-12-20 by the owner: the morning time is wall-clock time in the device's current time zone; a Dandy day runs from one morning time to the next (constraint above). Rejected: a midnight day, a second boundary beside the retry window and quiet hours; a fixed home zone, which ignores where the device is |
| OQ-18 | What does Dandy do when notification permission is denied or revoked: run in-app only, keep asking, or refuse setup? | B, D, E | Resolved 2026-12-20 by the owner: Dandy runs in-app only, and the app shows that notifications are off with a way to the system settings (constraint above). Rejected: blocking setup until granted; running in-app only with no notice |
| OQ-19 | Is the morning update built from the day's forecast or from the latest observed reading, and what does an intraday change compare? | A, B, D | Resolved 2026-12-20 by the owner: the morning update uses each source's forecast for the day's peak; an intraday change compares the latest current reading or updated forecast with the one it replaces; every reading is labelled forecast or current (constraint above). Rejected: current readings only, which understate the day at the morning time; whatever each source gives, unlabelled |
| OQ-20 | How often does Dandy check for an intraday change, given each source's update cadence, rate limits and cost? A floor or ceiling is a requirement; the schedule is design | D | Resolved 2026-12-20 by the owner: never more often than a source updates, and always inside every source's free tier; spike `0008` rules out a source whose free tier cannot cover the household (constraint above). Rejected: a fixed hourly check, which wastes calls on daily forecasts; a paid monthly budget. A public release revisits this |
| OQ-21 | How old may a reading be before the app marks it stale or stops showing it as today's? Split from OQ-19 on 2026-12-20 | C | Resolved 2026-12-20 by the owner: a reading from before the current Dandy day (OQ-17) is still shown, marked as not today's (constraint above). Rejected: a fixed age in hours, arbitrary and different for forecasts and current readings; never marking, which lets an old low reading pass for today's |
| OQ-22 | Are source responses cached only on the device, or also at the proxy, which would hold a location for a time (OQ-14)? | A, D | Resolved 2026-12-20 by the owner: only on the device; the device keeps each reading until its source next updates and makes no call meanwhile; the proxy keeps nothing (constraint above). Rejected: a proxy cache keyed by a rounded location, which amends OQ-14 and saves little with one device; deferring to spike `0008` |
| OQ-23 | What may the server hold to wake each device on its schedule (OQ-13)? | B, D, E | Resolved 2026-12-20 by the owner: the push token, the morning time, the time zone and the quiet-hours start, sent by the device whenever one changes; no location, profile or account (constraint above). Rejected: a token only with fixed wakes, late by up to the wake interval and throttled by iOS; holding the last location too, which overturns OQ-14 and OQ-22 |
| OQ-24 | Is a morning update sent on a day with no match and nothing high? | B | Resolved 2026-12-20 by the owner: always sent; on such a day it says so (constraint above). Rejected: no notification on a quiet day, where silence cannot be told from a failed fetch; a user setting for it |
| OQ-25 | May Dandy send crash reports or usage analytics off the device? | All | Resolved 2026-12-20 by the owner: crash reports only, after the user opts in, carrying no location, profile or identifier; no usage analytics; the tool is a technology decision (constraint above). Rejected: no telemetry at all, leaving crashes undiagnosed; crash reports and usage analytics on by default |
| OQ-26 | Are past days' readings kept to look back on? | F | Resolved 2026-12-20 by the owner: kept on the device for the last 14 Dandy days, browsable by day, as Should criterion R7 and candidate F, `0002-F6` reserved (constraint above). Rejected: history out of scope; 7 days, which a reaction found late can outrun; every reading kept, which needs retention and export rules |
