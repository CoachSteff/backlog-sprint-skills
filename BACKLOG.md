---
title: Backlog — backlog-sprint-skills
project: backlog-sprint-skills
next_id: 28
last_groomed: 2026-12-06
---

## Doing
## Ready

### B-001 Bring this repo's skills in line with the global copies  `P1`
- Added: 2026-12-06 · source: maintainer review 2026-12-06
- Done when: the backlog and sprint SKILL.md files match the maintainer's working copies, or every remaining difference is a documented, deliberate public-edition change listed in README; one sentence in README says which copy is canonical and how the other follows; the public copies name no person, private project, app or local path (`grep -i` for them finds nothing); each public SKILL.md keeps its attribution footer; MANUAL.md and HANDLEIDING.md still describe what the skills do.
- Notes: both SKILL.md files differ today; the global copies gained the backlog session status (5 Dec) and Craft-only wording (6 Dec). Every item below changes both copies.
### B-002 Make documentation part of done for user-facing items  `P2`
- Added: 2026-12-06 · source: maintainer review 2026-12-06 (docs written in parallel with the app)
- Done when: the backlog format says an item that changes what a user sees or does carries a `Docs:` line naming the guide page or section it updates, or links a docs item that ships in the same sprint; sprint lens 4 refuses such an item without one; the sprint brief template has a `Docs:` field; the format example shows one; MANUAL.md and HANDLEIDING.md explain it.
- Notes: the project these skills came from already works this way (guide updated with every release); the skills do not say so.
### B-003 Report four sprint numbers in every sprint review  `P2`
- Added: 2026-12-06 · source: maintainer review 2026-12-06
- Done when: `done` mode keeps `attempts: <n>` on the Done line instead of dropping it with the Sprint line; the sprint review shows lead time (Added to Done, median), first-pass yield (share closed at attempt 1), reopens, and escaped defects (new items whose source is a review of shipped work), each defined in one line and computed from BACKLOG.md only; computed once by hand on a real project backlog and the result written in the manual as an example.
### B-004 Give each worker its own ports in the brief  `P2`
- Added: 2026-12-06 · source: maintainer review 2026-12-06 (parallel workers collided on one browser debugging port)
- Done when: the sprint brief template has a `Ports:` field; step 4 tells the lead to hand each worker distinct ports from the project's block in PORTS.md (dev server and browser debugging) and to list them in the plan; no two workers in one sprint's plan share a port.
### B-005 Catch a worker that stalls while it still looks active  `P2`
- Added: 2026-12-06 · source: maintainer review 2026-12-06 (a worker stalled mid-task while still marked active)
- Done when: step 5 says: a worker that is active but whose session.jsonl has not changed for 30 minutes is stalled; the lead reads its last message and branch and either messages it once or takes over from its worktree, and records which in the backlog line; the check is one shell command given in the skill.
### B-006 Close items only on checks that live in the repo  `P2`
- Added: 2026-12-06 · source: maintainer review 2026-12-06 (check scripts lived in ignored folders)
- Done when: the brief's hand-back asks for the command that proves each criterion and requires any script it runs to be committed in the repo, not in an ignored folder; `done` mode's evidence line cites that command; a shared check helper gets one home in the repo.
### B-007 Turn recurring gotchas into tests during a groom  `P3`
- Added: 2026-12-06 · source: maintainer review 2026-12-06
- Done when: groom has a step: every note in the project's memory or handover that describes a code invariant ("X must stay last", "add every new Y to Z") becomes a backlog item whose Done when is a test that fails when the invariant breaks.

### B-009 Push backlog changes so backlog apps see them  `P2`
- Added: 2026-12-06 · source: maintainer review 2026-12-06 (a backlog app that reads BACKLOG.md from GitHub showed stale items while backlog commits waited locally)
- Done when: a backlog change made by the skill shows up in a backlog app that reads from GitHub within one refresh.
- Notes: decided 2026-12-06: push backlog-only commits straight away; the maintainer's working copy already does, this repo follows with B-001.


## Open

### B-024 Choose the authoritative backlog before capture or sprint intake  `P2`
- Added: 2026-12-22 · source: usability and interoperability review
- Done when: Walk the public backlog and sprint intake instructions against native-only, upstream-only, mixed, empty and unreadable fixtures, including .backlog/ and a custom path. Both skills identify the same store; mixed requires explicit choice, unreadable stops, and upstream-only never gets a shadow BACKLOG.md or a write during discovery. Record expected outcomes in both manuals.
- Checked: 2026-12-22, backlog/SKILL.md instructs the agent to create a missing root file; sprint step 0 looks for that file. Upstream Backlog.md can already own the repo under a configured directory.

### B-025 Plan an upstream-backed sprint without inventing Ready items  `P2`
- Added: 2026-12-22 · source: usability and interoperability review
- Done when: Publish a worked plan-only example using upstream CLI JSON and the original task IDs: one approved task with satisfied dependencies is selectable; an unapproved task, a dependency-blocked task and an unmapped status are not. Preserve AC and Definition of Done as separate checks; show missing CLI/version fallback with no writes, no second queue and no workers started.
- Checked: 2026-12-22, sprint step 1 picks Doing then Ready; upstream config.yml allows custom statuses, and its dependency-ready filter does not signify owner approval.

### B-026 Preserve owner-approved criteria during sprint sharpening  `P2`
- Added: 2026-12-22 · source: usability and interoperability review
- Done when: In the public sprint instructions and brief, each lens may report no change. In worked examples an already testable criterion stays verbatim, a verification detail can be added without changing the outcome, and a proposal that changes the outcome is recorded separately pending owner approval. Lane and standalone examples use the same rule.
- Checked: 2026-12-22, sprint step 1 requires each of four lenses to change the item and writes criteria back; a fully specified request can acquire unapproved scope.

### B-027 Describe the reserved format fields and checklists in the public skills  `P3`
- Added: 2026-12-24 · source: a Tabletop format review, Dec 2026
- Done when: the public backlog and sprint skills describe `format_version`, `Depends on` with IDs, and the `Acceptance criteria:` and `Definition of Done:` checklists; state that an item may be Ready with acceptance criteria and no `Done when`; give the rule that ticks and existing checklist lines are never removed or replaced; a repeat sharpen run on an item with checklists keeps every tick.
- Checked: 2026-12-24, the review found a sharpen run that removed ticked boxes and replaced checklist lines. Related to B-026.
- Notes: matters only once the new BACKLOG.md format is switched on in the Tabletop app (off today).
## Blocked
## Done
### B-023 Call the sprint lead the lead of one sprint  `P2`
- Added: 2026-12-21 · source: Steff, after v1.5.0 ("it's the lead for one sprint, not one project")
- Done when: no skill, README, MANUAL.md, HANDLEIDING.md or PATTERNS.md calls the lead an orchestrator or says it runs several sprints; lanes are parts of the lead's one sprint, named `Lane <letter>`; the rule that only one lead may be live in a project stays, worded as such; the diagram's worker card reads "Lanes and workers".
- Done: 2026-12-21 · evidence: grep for "orchestrator for one", "lead per project", "several sprints", "sprints at once" and "Orchestrate One" in the live files finds nothing; PNG re-rendered with rsvg-convert at 3840x2160 and checked by eye
- Released: v2.0.0

### B-022 Rename sprint-coordinator to sprint-orchestrator  `P2`
- Added: 2026-12-21 · source: Steff, after v1.5.0
- Done when: the skill lives at `sprint-orchestrator/` with name "Sprint Orchestrator"; README, MANUAL.md, HANDLEIDING.md, PATTERNS.md, the other skills and the scripts use the new name and call the top layer "sprint orchestrator"; the kickoff field is `Orchestrator:` and older kickoffs with `Coordinator:` still work; the diagram SVG and its 3840x2160 PNG show `/sprint-orchestrator`; `vibe-pointers.sh` swaps the old pointer for the new; the changelog tells existing users how to upgrade.
- Done: 2026-12-21 · evidence: a grep for "coordinat" in the live files finds only the legacy kickoff field and one verb; PNG re-rendered with rsvg-convert, which reproduces the old PNG byte for byte from the old SVG, so only the label changed; label checked by eye
- Released: v2.0.0

### B-021 Run the sprint skills in every agent tool, not only Craft Agents and Claude Code  `P1`
- Added: 2026-12-21 · source: Steff, after v1.4.3 (Claude Code, Codex, Antigravity, Vibe and the rest)
- Done when: `sprint/HARNESSES.md` maps every Craft Agents session tool the skills use to its equivalent in Claude Code, Codex, Antigravity, Mistral Vibe and Gemini CLI; `sprint/cli-worker.sh` starts a worker as a headless CLI process in its own worktree and waits for it; `sprint/vibe-pointers.sh` makes Vibe load the skills and its pointers pass Vibe's own validator; sprint, sprint-lead and sprint-coordinator describe CLI mode; README, MANUAL.md and HANDLEIDING.md name the tools and how to start a skill in each; no person's local path, machine or private project appears in the new files.
- Done: 2026-12-21 · evidence: launcher tested with real workers committing in throwaway worktrees: Codex 0.174.0 and Antigravity 1.6.0 in parallel, Gemini CLI 0.73.0; Vibe 3.2.7's SkillMetadata accepts all four pointers and rejects the originals on `name`; a grep for local paths and private names in the changed files finds nothing
- Released: v1.5.0

### B-020 Redraw the how-it-works diagram for the layers  `P2`
- Added: 2026-12-21 · source: Steff, after v1.4.2
- Done when: the diagram shows the coordinator, the sprint lead as the one who merges and ships, sprint sessions with workers, and the hand-back the watchdog guards; same CoachSteff identity, 8 cards or fewer is exceeded by one only if unavoidable; SVG and 3840x2160 PNG both updated; README alt text matches.
- Done: 2026-12-21 · evidence: 9 cards on the original 3 by 3 grid, built with the diagrammer builder; connectors rerouted so none crosses a card; PNG checked by eye
- Released: v1.4.3

### B-019 Bring the README in line with four skills and the watchdog  `P2`
- Added: 2026-12-21 · source: Steff, after v1.4.1
- Done when: the questions table covers sprint-lead and sprint-coordinator; "How it fits together" names all four skills, shows the layers and mentions the watchdog; the Mermaid diagram renders on GitHub.
- Done: 2026-12-21 · evidence: README sections updated; diagram checked on the GitHub page after the push
- Released: v1.4.2

### B-018 Detect a finished worker from its log, not from isActive  `P1`
- Added: 2026-12-21 · source: maintainer, live watchdog test (a child that had ended its turn still reported isActive true)
- Done when: the sprint skill's idle check and watchdog prompt, and the coordinator's lead check, read a final assistant line (isIntermediate false) in session.jsonl instead of isActive; no instruction relies on isActive being false.
- Done: 2026-12-21 · evidence: grep finds isActive only in the warnings not to use it
- Released: v1.4.1

### B-017 Give every delegating layer a watchdog  `P2`
- Added: 2026-12-21 · source: maintainer, so a child that stalls or crashes still wakes its parent
- Done when: the sprint skill has "Arm the watchdog (full mode)" with a reusable prompt; sprint-lead and sprint-coordinator point to it; one per parent, never per child; PATTERNS E5 and both manuals say so in one sentence each; no private tool or path named.
- Done: 2026-12-21 · evidence: sections added; grep for automation-console and private paths finds nothing
- Released: v1.4.0

### B-016 Keep the kickoff the only place for a bracketed skill mention  `P2`
- Added: 2026-12-21 · source: maintainer review of v1.3.0
- Done when: sprint-lead section 1 says the kickoff's first-line mention is the only bracketed skill mention and is never repeated in a brief, hand-back or message; sprint-coordinator says the same where it sends the kickoff; a grep finds no other bracketed skill mention in the repo.
- Done: 2026-12-21 · evidence: both paragraphs added; `grep -rn '\[skill:'` finds only the kickoff line in sprint-lead/SKILL.md
- Released: v1.3.1

### B-015 Teach layered orchestration: coordinator, lead, sprint sessions, workers  `P1`
- Added: 2026-12-21 · source: maintainer, after a long multi-lane run on a real app worked well (one coordinator, one lead, five parallel sprint sessions, one worker per item)
- Done when:
  1. A new `sprint-coordinator` skill (frontmatter, icon, attribution footer) describes the layer above several leads and never builds, edits a backlog or ships.
  2. `sprint-lead` has the shape choice (one sprint, lanes, coordinated) and the lanes section; `sprint` has "As a sprint session" and the rule on square-bracket skill mentions in messages; both match the maintainer's working copies except the documented public-edition wording.
  3. PATTERNS.md names the layers and adds the patterns behind them; MANUAL.md and HANDLEIDING.md explain the layers paragraph by paragraph alike; README lists the fourth skill and the install tree shows it.
  4. `grep -iE` for the maintainer's private names, apps, machines and local paths finds nothing outside the attribution footers; no em dashes in the new text.
  5. CHANGELOG entry and release v1.3.0 with tag.
- Started: 2026-12-21
- Done: 2026-12-21 · evidence: sprint-coordinator/SKILL.md with frontmatter, icon and footer; sprint-lead sections 3b and 6, sprint "As a sprint session" and "Messages between sessions" (commit 2c40e2a); PATTERNS E1-E7, MANUAL and HANDLEIDING "lanes and a coordinator", README table and tree (b805007); private-name grep finds nothing new; no em dashes in changed files
- Released: v1.3.0

### B-014 Run app-window and screenshot checks on the strongest model  `P2`
- Added: 2026-12-21 · source: maintainer, after mid-tier workers missed screenshot defects
- Done: 2026-12-21 · evidence: sprint-lead section 4 names the exception, its review rule and the no-strong-model fallback; MANUAL.md and HANDLEIDING.md say the same in one sentence each
- Released: v1.2.1

### B-013 Describe sprint-lead in MANUAL.md and HANDLEIDING.md  `P2`
- Done: 2026-12-20 · evidence: both manuals have a "sprint lead" section (kickoff, facts card, model per worker, brief block, release grant), a quick-reference row, and the grant line under what not to do; the Dutch section mirrors the English paragraph by paragraph
- Released: v1.2.0

### B-012 Add a sprint-lead orchestrator skill  `P2`
- Added: 2026-12-20 · source: maintainer
- Done: 2026-12-20 · evidence: `sprint-lead/SKILL.md` with frontmatter and attribution footer; README table and install tree list it; grep for private names finds only the footer · commit 497aff3
- Released: v1.2.0

### B-011 Ship the full CC BY-SA 4.0 legal text as LICENSE  `P3`
- Added: 2026-12-15 · source: Steff, public-repo alignment session 261215-proud-comet
- Done when:
  1. `LICENSE` holds the official CC BY-SA 4.0 legal code, with one copyright line in Steff Vanhaverbeke's name only.
  2. GitHub detects the licence (`gh repo view --json licenseInfo` is no longer "Other").
- Done: 2026-12-15 · evidence: LICENSE replaced with the official text; licence detection checked after the push.
- Released: v1.1.1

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
