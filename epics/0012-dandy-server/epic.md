---
title: "Epic 0012: Dandy server"
description: "The server side of Dandy: a wake schedule that pushes each device at its morning time and through the day, and a proxy that adds source keys, holding nothing beyond what each device registers"
id: "0012"
type: epic
status: needs-decomposition
priority: med
milestone: null
children: []
created: "2026-12-20"
updated: "2026-12-20"
github_issue: null
---

# Epic 0012: Dandy server

## Summary

Dandy runs a server that wakes each device by push on its schedule, and a
proxy through which the device reaches keyed sources. The device keeps doing
the work: it fetches, matches and words every notification. The server holds
only what it needs to wake a device; the proxy keeps nothing it relays. Epic
`0002` owns the conditions, their delivery and what the device does when
woken; this epic owns the server side.

The need was decided by the repository owner through epic `0002`'s resolved
questions (`0002` OQ-13, OQ-14, OQ-22, OQ-23). On 2026-12-20 the owner placed
the server in an epic of its own rather than as a candidate Feature of epic
`0002`. This file is the record of that placement. Nothing here is designed,
no hosting or push provider is chosen, and no Feature specification exists.
The candidate cut is proposed and awaits the owner's confirmation (OQ-1).

## Business Value

**The problem.** iOS and Android throttle background work on the device, so
an update scheduled there alone can run late or be skipped (`0002` OQ-13). A
source key shipped in the app can be extracted and is replaced only by an app
update (`0002` OQ-14).

**The solved state.** The morning update arrives at the chosen time with the
app closed, the retry and intraday checks run on schedule, and no source key
leaves Dandy's server, while no location, profile or account is kept off the
device.

Who it is for. Where two of them want different things, the primary persona's
need wins.

| Persona                                     | Standing  | Goal                                                                  |
| ------------------------------------------- | --------- | --------------------------------------------------------------------- |
| Owner of an allergic, brachycephalic dog    | Primary   | The morning update at the chosen time, with the app closed            |
| Household member with their own allergies   | Secondary | The same, for their own device                                        |
| Pet owner on a later public release         | Future    | Nothing built for them now; no choice here may block a store release  |

What it costs them without it:

| Pain                         | Cost                                                                   |
| ---------------------------- | ---------------------------------------------------------------------- |
| Background work is throttled | The morning update, the retry or an intraday check runs late or not at all |
| Keys ship in the app         | An extracted key spends the household's free tier; a swap needs an app update |

## Success criteria

| #  | Criterion                                                                                                  | Tier   | Source               |
| -- | ---------------------------------------------------------------------------------------------------------- | ------ | -------------------- |
| R1 | Each registered device is woken by push at its morning time, in its current time zone                       | Must   | `0002` OQ-13, OQ-17  |
| R2 | The device is woken after its morning time, so a failed fetch is retried until the next morning time        | Must   | `0002` OQ-9, OQ-13   |
| R3 | The device is woken through the day for intraday checks, never more often than the sources update           | Should | `0002` OQ-13, OQ-20  |
| R4 | The device's push token, morning time, time zone and quiet-hours start reach the server whenever one changes | Must   | `0002` OQ-23         |
| R5 | The device reaches every keyed source through the proxy, and no source key ships in the app                 | Must   | `0002` OQ-14         |
| R6 | The proxy keeps no location, request or response it relays                                                 | Must   | `0002` OQ-14, OQ-22  |
| R7 | The server holds, per device, only its push token, morning time, time zone and quiet-hours start            | Must   | `0002` OQ-23         |

## Features

Proposed 2026-12-20; awaiting the owner's confirmation (OQ-1). Ids are
reserved so citations stay stable; a Feature joins `children` when its
specification is written. The two are cut by capability: each delivers value
with the other unbuilt, and the proxy leaves scope if spike `0008` picks only
keyless sources (OQ-6).

| Candidate | Feature id          | Name             | Invariant it carries                                                                     | Serves         |
| --------- | ------------------- | ---------------- | ---------------------------------------------------------------------------------------- | -------------- |
| A         | `0012-F1`, reserved | Wake schedule    | A wake carries no conditions, matches or wording; the server holds per device only the four registered fields | R1, R2, R3, R4, R7 |
| B         | `0012-F2`, reserved | Source key proxy | A relayed request gains the source key and leaves nothing behind at the proxy            | R5, R6         |

## Constraints

| Constraint                                                                                          | Source                    | What it rules out                                                         |
| --------------------------------------------------------------------------------------------------- | ------------------------- | ------------------------------------------------------------------------- |
| The server wakes the device by push; the device fetches, matches and words the notification, and no profile data reaches the server | Owner, 2026-12-20 (`0002` OQ-13) | A server that matches profiles or writes or sends the notification's content; delivery left to the operating system's background scheduling alone |
| No source key ships in the app; the proxy adds the key, sees the request's location and stores none of it | Owner, 2026-12-20 (`0002` OQ-14) | A key embedded in the app; a proxy that logs or keeps locations     |
| The server never fetches conditions on its own                                                      | Owner, 2026-12-20 (`0002` OQ-15) | A server-side fetch, and the location it would need                 |
| Nothing is cached at the proxy                                                                      | Owner, 2026-12-20 (`0002` OQ-22) | A server-side cache of readings or locations, keyed by rounded location or otherwise |
| The server holds, per device, only its push token, morning time, time zone and quiet-hours start, sent by the device when one changes; no location, profile or account | Owner, 2026-12-20 (`0002` OQ-23) | Locations, profiles or accounts on the server; a wake schedule the device cannot update; fixed wakes from a token alone |
| The morning time is wall-clock time in the device's current time zone; a Dandy day runs from one morning time to the next | Owner, 2026-12-20 (`0002` OQ-17) | A wake pinned to a home zone or to UTC; a wake schedule blind to daylight saving |
| A source is checked no more often than it updates and always inside its free tier                    | Owner, 2026-12-20 (`0002` OQ-20) | Intraday wakes faster than a source publishes; proxy traffic beyond a source's free tier; a paid source plan |
| Dandy collects no usage analytics                                                                   | Owner, 2026-12-20 (`0002` OQ-25) | Usage analytics drawn from wake or proxy traffic                     |
| The household comes first; a public release must stay possible                                      | Owner, 2026-12-05 (`0002` constraint) | Accounts or store work in this epic; a choice that rules out a store release |

## Boundaries

| Concern                                                                  | Owner                                   |
| ------------------------------------------------------------------------ | --------------------------------------- |
| Choosing the sources, and so which need a key                            | Spike `0008`, under epic `0002`         |
| Fetching, caching on the device, matching and wording, once woken        | Epic `0002` (`0002-F1`, `0002-F2`, `0002-F4`, `0002-F5`); epic `0003` for matching |
| The morning time and quiet-hours start as settings the user changes      | `0002-F2`                               |
| Crash reporting from the device                                          | Epic `0002` (`0002` OQ-25)              |
| Sending the registered fields from the device, and calling the proxy      | Open (OQ-7)                             |
| Waking the device on schedule; holding each device's registration       | This epic, candidate A                  |
| Adding source keys to the device's requests                              | This epic, candidate B                  |

## Open questions

| ID   | Question                                                                                                                         | Blocks | Resolution |
| ---- | -------------------------------------------------------------------------------------------------------------------------------- | ------ | ---------- |
| OQ-1 | Is the candidate cut, A wake schedule and B source key proxy, confirmed?                                                          | All    | Open       |
| OQ-2 | Where is the server hosted, and on what technology? A technology decision for the owner                                          | A, B   | Open       |
| OQ-3 | What may the server and proxy cost to run each month? `0002` OQ-20 rules out paid source plans but says nothing of hosting       | A, B   | Open       |
| OQ-4 | Which push provider or providers wake iOS and Android devices? A technology decision for the owner                               | A      | Open       |
| OQ-5 | With no account (`0002` OQ-23), how do the server and proxy tell a Dandy device from any caller? Without it, anyone can register wakes or spend the sources' free tiers through the proxy. Readings: platform attestation; a per-install secret, which adds a field `0002` OQ-23 does not allow; no check, accepting the abuse for the household release | A, B | Open |
| OQ-6 | Which sources go through the proxy? Depends on spike `0008`. If every chosen source is keyless, does B leave scope, or does the device still call through the proxy? | B | Open |
| OQ-7 | Which epic owns the device side: sending the four registered fields when one changes, and calling sources through the proxy? Readings: this epic, client and server together; or epic `0002`'s Features that own the settings (`0002-F2`) and the fetch (`0002-F1`) | A, B | Open |
| OQ-8 | What may the server and proxy record to be operated (errors, request counts), given the proxy keeps nothing it relays and Dandy collects no usage analytics (`0002` OQ-25)? | A, B | Open |
| OQ-9 | When is a device's registration deleted: when the push provider reports its token invalid, after a period with no update, on request from the device, or never? | A | Open |
