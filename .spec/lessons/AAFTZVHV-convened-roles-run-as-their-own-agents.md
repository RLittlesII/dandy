---
title: "Lesson AAFTZVHV: Convened roles run as their own agents"
description: "A lead session running /spec did the spec-author work inline instead of starting spec-author as its own agent"
type: lesson
kind: process
---

# Lesson AAFTZVHV: Convened roles run as their own agents

**Date:** 2026-12-20
**Kind:** process

## Symptom

The owner ran `/spec` to amend 0003-F3 for QUESTION-QHMM28. The lead session read
`.claude/agents/spec-author.md` and then did the spec-author work itself: discovery, the amendment committed as
`f170838` (`chore(0010): amend 0003-F3 to keep a permanent allergen id and retire rather than remove`), and the first fixes for
the review findings. Only spec-reviewer ran as its own agent. The owner caught it by asking whether the lead was
acting "as" spec-author or invoking the agent, and ruled: "Your rules tell you to run the agents, not impersonate
them."

## Root cause

`.claude/commands/spec.md` line 6 says "Convene these roles as the body directs" and line 11 says "Read each
role's contract before acting as it". The lead took "acting as it" as leave to play the role inline and chose that
reading without asking, though "convene" and the role agents installed at `.claude/agents/<role>.md` point to
starting each role as its own agent. Reviewer independence held, since the reviewer did not author, but the
author role ran without its own agent.

Evidence: `f170838` is in history; which session wrote it is not, so the role routing is recorded only in the
owner's session of 2026-12-20, outside the repository. Ten of the twelve files in `.claude/commands/` carry the same
two lines.

## Spec delta

None. Process lesson; 0003-F3's content is unaffected by who authored it.

## Skill

`dandy-conventions` § Roles: when a command convenes roles, the lead starts each role as its own agent and routes
between them; it never writes a role's artifact itself; when unsure, it asks. The commands are copies from
RLittlesII/agents (README § Agents), so they are not edited here; the "acting as it" wording is to be raised
upstream in RLittlesII/agents.
