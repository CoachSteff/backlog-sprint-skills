# Changelog

Everything that ships in the skills, newest first. The format follows
[Keep a Changelog](https://keepachangelog.com/en/1.1.0/); versions follow [Semantic Versioning](https://semver.org).
Each line ends with its backlog item.

## [Unreleased]

## [2.0.0] - 2026-12-21

### Changed

- **Breaking:** `sprint-coordinator` is now `sprint-orchestrator`, started with `/sprint-orchestrator`, and the layer above the sprint leads is called the sprint orchestrator everywhere: skills, README, manuals, patterns and the diagram. A lead's kickoff field is `Orchestrator:`; kickoffs that still say `Coordinator:` keep working (B-022).
- The sprint lead is the lead of one sprint, not an orchestrator of a project. A big sprint is split into lanes, named `Lane A`, `Lane B`, each run by a sprint session, and it stays one sprint; only one lead may be live in a project at a time. The diagram's worker card now reads "Lanes and workers" (B-023).
- `sprint/HARNESSES.md`: Claude Code and Mistral Vibe workers are now tested too, with the sign-in each CLI needs (B-021).

### Upgrading

Delete the `sprint-coordinator/` folder from your skills directory and copy in `sprint-orchestrator/`. On Mistral Vibe, run `sprint/vibe-pointers.sh` again; it replaces the old pointer.

## [1.5.0] - 2026-12-21

### Added

- `sprint/HARNESSES.md`: how the sprint skills run in Claude Code, Codex, Antigravity, Mistral Vibe and Gemini CLI, with the Craft Agents tool behind each step mapped to its equivalent there, tested launch lines and the traps found testing them (B-021).
- `sprint/cli-worker.sh`: start a worker as a headless agent process in its own git worktree, and wait until one needs review; any installed tool can be the worker, whichever tool leads (B-021).
- `sprint/vibe-pointers.sh`: lets Mistral Vibe load the skills, which it otherwise skips because their names are display names (B-021).

### Changed

- `sprint`, `sprint-lead` and `sprint-coordinator` have a CLI mode next to full and light mode, so workers, lanes and coordinators run outside Craft Agents; README, MANUAL.md and HANDLEIDING.md name the supported tools and how to start a skill in each (B-021).

## [1.4.3] - 2026-12-21

### Changed

- The how-it-works diagram shows the sprint coordinator, the sprint lead as the one who merges and ships, sprint sessions with their workers, and the hand-back path the watchdog guards (B-020).

## [1.4.2] - 2026-12-21

### Changed

- README: the questions table covers the sprint lead and the coordinator, and "How it fits together" shows the layers in a diagram and explains the single owner of backlog and shipping and the watchdog (B-019).

## [1.4.1] - 2026-12-21

### Fixed

- `sprint` and `sprint-coordinator`: a worker or lead that ended its turn without handing back is recognised from the last line of its session log; `isActive` stays true after a turn ends, so the old check never fired (B-018).

## [1.4.0] - 2026-12-21

### Added

- `sprint`: arm one watchdog per delegating session, a scheduled check over all its children that wakes it as soon as one hands back, blocks, goes quiet or hits an error; `sprint-lead` and `sprint-coordinator` use it for their own children. PATTERNS.md and both manuals explain why (B-017).

## [1.3.1] - 2026-12-21

### Fixed

- `sprint-lead` and `sprint-coordinator`: the kickoff's first-line skill mention is the only bracketed one; a lead never repeats it in a brief, hand-back or message, because a sprint session or worker that receives it would start acting as a second lead (B-016).

## [1.3.0] - 2026-12-21

### Added

- `sprint-coordinator` skill: the layer above several sprint leads, for a goal that spans projects or must run while the owner is away. It turns the goal into decisions, starts one lead per project, watches the live system, routes questions and gives one final report; it never builds, edits a backlog or ships (B-015).
- `sprint-lead`: a shape choice (one sprint, lanes, coordinated) and a lanes section: one sprint session per theme, seams first, the lead as the only backlog writer, merger and shipper, serialised ship batches, hotfix workers, a machine-load check and per-item worktree removal (B-015).
- `sprint`: what changes when it runs as a sprint session under a lead, and a rule against square-bracket skill mentions in messages between sessions (B-015).
- PATTERNS.md section E, "Scaling up", with the roles table extended; MANUAL.md and HANDLEIDING.md explain lanes and the coordinator; README lists the fourth skill (B-015).

## [1.2.1] - 2026-12-21

### Changed

- `sprint-lead`: a check of an app's windows or screenshots, and the review of those screenshots, always runs on the strongest model; without one the visual criteria stay unverified. Both manuals say so (B-014).

## [1.2.0] - 2026-12-20

### Added

- `sprint-lead` skill: the orchestrator around one sprint, with a kickoff, a project facts card, cost-first model choice per worker with one-tier escalation, a brief block for behaviour, visual, external-state, spike, shared-resource and release facts, a default lock, and release only on an explicit per-sprint grant (B-012).
- MANUAL.md and HANDLEIDING.md explain the sprint lead: kickoff, project facts, model per worker, brief facts and release grants (B-013).

## [1.1.1] - 2026-12-15

### Fixed

- `LICENSE` holds the full official CC BY-SA 4.0 legal text, so GitHub recognises the licence. The copyright line names Steff Vanhaverbeke only (B-011).

## [1.1.0] - 2026-12-15

### Added

- `TRADEMARKS.md`: the content is CC BY-SA 4.0, the CoachSteff name, logos and signature are reserved, and it lists the diagram that carries the logo (B-010).
- `CONTRIBUTING.md`: an example for educational purposes, copy it, no issues or pull requests (B-010).
- README badges and the educational-example notice (B-010).

### Changed

- GitHub issues and projects are switched off (B-010).

## [1.0.0] - 2026-12-13

### Added

- The `/backlog` skill: keeps `BACKLOG.md` in a project, captures items with hard "done when" criteria, grooms them and closes them only with evidence.
- The `/sprint` skill: takes three to six ready items, briefs a worker for each, checks the result against the criteria and closes the item.
- `PATTERNS.md`, `MANUAL.md` and its Dutch version `HANDLEIDING.md`, a diagram of how the pieces connect, and the CC BY-SA 4.0 licence.

[Unreleased]: https://github.com/CoachSteff/backlog-sprint-skills/compare/v2.0.0...HEAD
[2.0.0]: https://github.com/CoachSteff/backlog-sprint-skills/compare/v1.5.0...v2.0.0
[1.5.0]: https://github.com/CoachSteff/backlog-sprint-skills/compare/v1.4.3...v1.5.0
[1.2.1]: https://github.com/CoachSteff/backlog-sprint-skills/compare/v1.2.0...v1.2.1
[1.2.0]: https://github.com/CoachSteff/backlog-sprint-skills/compare/v1.1.1...v1.2.0
[1.1.1]: https://github.com/CoachSteff/backlog-sprint-skills/compare/v1.1.0...v1.1.1
[1.1.0]: https://github.com/CoachSteff/backlog-sprint-skills/compare/v1.0.0...v1.1.0
[1.0.0]: https://github.com/CoachSteff/backlog-sprint-skills/releases/tag/v1.0.0
