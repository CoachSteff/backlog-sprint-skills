---
title: Backlog — backlog-sprint-skills
project: backlog-sprint-skills
next_id: 10
last_groomed: 2026-12-06
---

## Doing
## Ready
### B-001 Bring this repo's skills in line with the global copies  `P1`
- Added: 2026-12-06 · source: SOP review, session 261206-witty-carbon
- Done when: `diff -rq backlog ~/.agents/skills/backlog` and `diff -rq sprint ~/.agents/skills/sprint` show no SKILL.md differences, or every remaining difference is a documented, deliberate public-edition change listed in README; one sentence in README says which copy is canonical and how the other follows; MANUAL.md and HANDLEIDING.md still describe what the skills do.
- Notes: both SKILL.md files differ today; the global copies gained the backlog session status (5 Dec) and Craft-only wording (6 Dec). Every item below changes both copies.
### B-002 Make documentation part of done for user-facing items  `P2`
- Added: 2026-12-06 · source: Steff (SOP review): docs written in parallel with the app
- Done when: the backlog format says an item that changes what a user sees or does carries a `Docs:` line naming the guide page or section it updates, or links a docs item that ships in the same sprint; sprint lens 4 refuses such an item without one; the sprint brief template has a `Docs:` field; the format example shows one; MANUAL.md and HANDLEIDING.md explain it.
- Notes: Future Thinking Studio already works this way (guide repo updated with every release, B-024, B-094); the skills do not say so.
### B-003 Report four sprint numbers in every sprint review  `P2`
- Added: 2026-12-06 · source: SOP review, session 261206-witty-carbon
- Done when: `done` mode keeps `attempts: <n>` on the Done line instead of dropping it with the Sprint line; the sprint review shows lead time (Added to Done, median), first-pass yield (share closed at attempt 1), reopens, and escaped defects (new items whose source is a review of shipped work), each defined in one line and computed from BACKLOG.md only; computed once by hand on future-thinking-studio and the result written in the manual as an example.
### B-004 Give each worker its own ports in the brief  `P2`
- Added: 2026-12-06 · source: SOP review (Future Thinking Studio workers collided on one Chrome debugging port, B-040)
- Done when: the sprint brief template has a `Ports:` field; step 4 tells the lead to hand each worker distinct ports from the project's block in PORTS.md (dev server and browser debugging) and to list them in the plan; no two workers in one sprint's plan share a port.
### B-005 Catch a worker that stalls while it still looks active  `P2`
- Added: 2026-12-06 · source: SOP review (B-106 in sprint 261204-sleek-tulip stalled with isActive true)
- Done when: step 5 says: a worker that is active but whose session.jsonl has not changed for 30 minutes is stalled; the lead reads its last message and branch and either messages it once or takes over from its worktree, and records which in the backlog line; the check is one shell command given in the skill.
### B-006 Close items only on checks that live in the repo  `P2`
- Added: 2026-12-06 · source: SOP review (Future Thinking Studio's check scripts live in ignored notes/ folders)
- Done when: the brief's hand-back asks for the command that proves each criterion and requires any script it runs to be committed in the repo, not in an ignored folder; `done` mode's evidence line cites that command; a shared check helper gets one home in the repo (LeftBrain lesson on shared check scripts).
### B-007 Turn recurring gotchas into tests during a groom  `P3`
- Added: 2026-12-06 · source: SOP review, session 261206-witty-carbon
- Done when: groom has a step: every note in the project's memory or handover that describes a code invariant ("X must stay last", "add every new Y to Z") becomes a backlog item whose Done when is a test that fails when the invariant breaks.

### B-009 Push backlog changes so Tabletop sees them  `P2`
- Added: 2026-12-06 · source: SOP review (Tabletop reads BACKLOG.md from GitHub; Future Thinking Studio main was 2 commits ahead, so its newest items were invisible there)
- Done when: a backlog change made by the skill shows up in Tabletop within one refresh.
- Notes: Steff, 2026-12-06: yes, push straight away. Global skill changed the same day (~/.agents/skills backlog, "Push backlog-only commits"); this repo's copy follows with B-001. Still to check: a change shows in Tabletop after one refresh.


## Open
### B-008 Write the pattern down without tool-specific words  `P3`
- Added: 2026-12-06 · source: SOP review, session 261206-witty-carbon
- Done when: (not yet defined) a PATTERN.md that any dev agent can follow: the BACKLOG.md format, the worker brief, the hand-back contract, the roles, and the numbers of B-003, with no Craft Agents tool names.
- Checked: 2026-12-06, parked by Steff ("let's wait for now").

## Blocked
## Done
## Dropped
