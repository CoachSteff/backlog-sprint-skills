# Changelog

Everything that ships in the skills, newest first. The format follows
[Keep a Changelog](https://keepachangelog.com/en/1.1.0/); versions follow [Semantic Versioning](https://semver.org).
Each line ends with its backlog item.

## [Unreleased]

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

[Unreleased]: https://github.com/CoachSteff/backlog-sprint-skills/compare/v1.2.1...HEAD
[1.2.1]: https://github.com/CoachSteff/backlog-sprint-skills/compare/v1.2.0...v1.2.1
[1.2.0]: https://github.com/CoachSteff/backlog-sprint-skills/compare/v1.1.1...v1.2.0
[1.1.1]: https://github.com/CoachSteff/backlog-sprint-skills/compare/v1.1.0...v1.1.1
[1.1.0]: https://github.com/CoachSteff/backlog-sprint-skills/compare/v1.0.0...v1.1.0
[1.0.0]: https://github.com/CoachSteff/backlog-sprint-skills/releases/tag/v1.0.0
