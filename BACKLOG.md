---
title: Backlog — backlog-sprint-skills
project: backlog-sprint-skills
next_id: 11
last_groomed: 2026-12-06
---

## Doing
## Ready

### B-009 Push backlog changes so backlog apps see them  `P2`
- Added: 2026-12-06 · source: maintainer review 2026-12-06 (a backlog app that reads BACKLOG.md from GitHub showed stale items while backlog commits waited locally)
- Done when: a backlog change made by the skill shows up in a backlog app that reads from GitHub within one refresh.
- Notes: decided 2026-12-06: push backlog-only commits straight away; the maintainer's working copy already does, this repo follows with B-001.

## Open

## Blocked
## Done
### B-010 Align with the go-public standard  `P2`
- Added: 2026-12-13 · source: Steff, rule R27 and the public-repo standard (session 261213-ivory-flint)
- Done when:
  1. The `go-public` skill's scan (secrets in tree and history, client and partner names, names of Steff's other apps, home paths) finds nothing, or what it found is removed.
  2. The licence is checked: CC BY-SA 4.0 stays, in Steff's name; no change.
  3. `TRADEMARKS.md` reserves the CoachSteff name, logos, marks and the "Designed by CoachSteff" signature; bundled third-party code carries its own licence file, checked on its registry.
  4. `CONTRIBUTING.md` and a notice under the README title say: an example for educational purposes, copy and adapt freely, no issues or pull requests; GitHub issues are switched off.
  5. `CHANGELOG.md` follows Keep a Changelog, the manifest carries the version, and a first annotated tag with a GitHub release exists (`release` skill); `AGENTS.md` points to the release process.
- Done: 2026-12-15 · evidence: scan clean in tree and history; CC BY-SA 4.0 kept; TRADEMARKS.md (lists the logo diagram), CONTRIBUTING.md, README top; CHANGELOG.md, v1.0.0 and v1.1.0 releases; issues off.
- Released: v1.1.0
### B-008 Write the patterns down without tool-specific words  `P3`
- Done: 2026-12-06 · evidence: PATTERNS.md written (roles, 21 patterns in four groups, brief template with report-back, the four numbers, anti-patterns, adoption steps); `grep` finds no session tool names and no em dashes; linked from README.
## Dropped
