# Backlog & Sprint: Planning Skills for AI Agents

A set of skills by Steff Vanhaverbeke ([CoachSteff.live](https://coachsteff.live)) for Claude Code and Craft Agents that give a project one honest list of work
and a disciplined way to get through it. The backlog says **what** still has to be done; the
sprint says **who** does it and **how** you know it is really done.

<p>
  <a href="https://github.com/CoachSteff/backlog-sprint-skills/releases"><img alt="Release" src="https://img.shields.io/github/v/release/CoachSteff/backlog-sprint-skills?color=00BFFF&label=release"></a>
  <a href="LICENSE"><img alt="Licence: CC BY-SA 4.0" src="https://img.shields.io/badge/licence-CC%20BY--SA%204.0-659E2E"></a>
  <a href="TRADEMARKS.md"><img alt="Brand: all rights reserved" src="https://img.shields.io/badge/brand-all%20rights%20reserved-393939"></a>
  <a href="CONTRIBUTING.md"><img alt="Purpose: educational example" src="https://img.shields.io/badge/purpose-educational%20example-393939"></a>
  <a href="CONTRIBUTING.md"><img alt="Contributions: not accepted" src="https://img.shields.io/badge/contributions-not%20accepted-393939"></a>
  <a href="backlog/SKILL.md"><img alt="Format: SKILL.md" src="https://img.shields.io/badge/format-SKILL.md-393939"></a>
  <a href="CHANGELOG.md"><img alt="Keep a Changelog" src="https://img.shields.io/badge/changelog-keep%20a%20changelog-393939"></a>
</p>

> **An example for educational purposes.** These skills are published to learn from. Copy them, fork them and adapt them under the [CC BY-SA 4.0 licence](LICENSE), without the CoachSteff brand ([TRADEMARKS.md](TRADEMARKS.md)). It does not take contributions: issues and pull requests are closed without review ([CONTRIBUTING.md](CONTRIBUTING.md)).


Four skills, one contract:

| Skill | Command | What it does |
|---|---|---|
| **Backlog** | `/backlog` | Keeps `BACKLOG.md` in your project: captures items with hard "done when" criteria, grooms them, and closes them only with evidence. |
| **Sprint** | `/sprint` | Takes three to six items from the backlog, sharpens their criteria, hands each to a worker, checks the result against the criteria and closes the item. |
| **Sprint Lead** | `/sprint-lead` | The lead of one sprint: a short kickoff, verified project facts, the cheapest model that can do each item (one step up after a failed review), what every worker brief must carry, locks for shared resources, and release only on an explicit grant. For bigger work it runs several sprints at once as lanes, and stays the only one who writes the backlog, merges and ships. |
| **Sprint Orchestrator** | `/sprint-orchestrator` | The layer above several leads, for a goal that spans projects or must run while you are away: turns your goal into decisions, starts one lead per project, watches the live system, and gives one final report. It never builds or ships. |

They are the natural next step after [Handover & Resume](https://github.com/CoachSteff/handover-skills),
which carry a session across a boundary. Together they answer five different questions:

| Question | Skill |
|---|---|
| What still has to be done? | `/backlog` |
| Who does it, and is it really done? | `/sprint` |
| Who runs the sprint when I hand it off, or when the work is too big for one sprint? | `/sprint-lead` |
| Who keeps a big goal moving across projects while I am away? | `/sprint-orchestrator` |
| How does the next session pick up where this one stopped? | `/handover` and `/resume` |

## Why bother

Work you agree on in a chat disappears when the chat closes. And an AI agent is far too quick to
say "done": it reports success on its own word. These skills fix both. Every piece of work lands
in one file in the repo, and an item only closes when every one of its criteria has been checked
against reality: a test that passes, a page you can see, a number that matches.

## How it fits together

<img src="assets/how-it-works.png" alt="You ask the /backlog skill, which writes BACKLOG.md, the one list, or hand a big goal to /sprint-orchestrator, which starts sprint leads. /sprint-lead takes ready items from BACKLOG.md, guided by PATTERNS.md, and briefs sprint sessions and workers, one item each; they hand back to the lead, which merges, ships and watches. The workers' checks prove the work and go back to BACKLOG.md as evidence, and /handover cites backlog IDs for the next session." width="100%">

You bring the ideas and take the decisions. The `/backlog` skill turns them into items in
`BACKLOG.md`, the one list. `/sprint` takes the items that are ready and briefs one worker per
item, each in its own worktree. Workers prove their work with checks anyone can rerun, and an
item only closes in `BACKLOG.md` with that evidence. New work found along the way goes back into
the backlog. [PATTERNS.md](PATTERNS.md) is the working agreement behind all four skills, and
`/handover` hands the next session the backlog IDs instead of a copy of the list.

When the work grows, the same loop gets layers on top. You add only the layers the work needs:

```mermaid
graph TD
    O[You] --> C[Sprint orchestrator<br/>one per goal]
    C --> L[Sprint lead<br/>one per sprint]
    O -. small work .-> L
    L --> S1[Sprint session A<br/>one per lane]
    L --> S2[Sprint session B]
    S1 --> W1[Worker<br/>one per item]
    S1 --> W2[Worker]
    S2 --> W3[Worker]
    L --> H[Hotfix worker]
```

The sprint lead is the only one who writes the backlog, merges and ships, so parallel lanes never
fight over the same file or release. Every layer reports to the one above it. Each parent also
arms one **watchdog**, a scheduled check that wakes it when a child hands back, blocks, goes quiet
or hits an error, so a worker that crashes silently is still noticed.

## The patterns behind it

[PATTERNS.md](PATTERNS.md) sets out the working agreement these skills automate, with no tool-specific wording, so you can hand it to any coding agent.

## The artifact

```
{project-root}/
├── BACKLOG.md                  # the one list: Doing, Ready, Open, Blocked, Done, Dropped
└── backlog/
    └── archive-YYYY.md         # Done and Dropped items older than 30 days
```

Each item has a permanent ID (`B-001`), a priority (`P1` to `P3`), and a `Done when` line that
someone who was not there can check. An item without one stays in `Open` and cannot enter a
sprint.

## Install

Drop the folders into your agent's `skills/` directory:

- **Claude Code:** `~/.claude/skills/` (global) or `.claude/skills/` (per project)
- **Codex, Antigravity, Mistral Vibe, Gemini CLI:** `~/.agents/skills/` (global) or `.agents/skills/` (per project); all four read it
- **Craft Agents:** your workspace's `skills/` folder

```
skills/
├── backlog/
│   ├── SKILL.md
│   └── icon.svg
├── sprint/
│   ├── SKILL.md
│   ├── HARNESSES.md
│   ├── cli-worker.sh
│   ├── vibe-pointers.sh
│   └── icon.svg
├── sprint-lead/
│   ├── SKILL.md
│   └── icon.svg
└── sprint-orchestrator/
    ├── SKILL.md
    └── icon.svg
```

**Mistral Vibe** only loads a skill whose `name:` is its folder name, and these skills carry
display names for Craft Agents. Run `bash ~/.agents/skills/sprint/vibe-pointers.sh ~/.agents/skills`
once after installing or updating; it gives Vibe a small pointer per skill.

Start a skill with `/backlog` in Claude Code, Antigravity and Vibe, `$backlog` in Codex, or by
asking for it in Gemini CLI. `/backlog` needs only `git` and a shell. `/sprint` picks one of three
modes from the tools it finds:

- **Craft Agents (full mode):** every worker is a separate session you can see in the sidebar,
  linked to the sprint with labels. The first sprint in a workspace offers to add the few labels
  and statuses it needs.
- **Any tool with a shell (CLI mode):** every worker is a headless agent process (`claude`,
  `codex`, `agy`, `vibe` or `gemini`) in its own git worktree, started and awaited by
  `sprint/cli-worker.sh`. A Codex lead can run Claude Code workers and the other way round.
  `sprint/HARNESSES.md` has the launch line per tool and the traps found testing them.
- **Subagents (light mode):** for small non-code items, workers can be subagents inside your
  session. Same planning, same review, but you only see their reports.

Lanes and the sprint orchestrator need full or CLI mode, because a subagent cannot reliably start
subagents of its own.
The layers, from the top: sprint orchestrator (one per goal), sprint lead (one per sprint, one live per project), sprint
session (one per lane), worker (one per item). Use only the layers the work needs; most sprints
are a lead and its workers. [PATTERNS.md](PATTERNS.md), section E, explains why each layer exists.

## Licence

© 2026 Steff Vanhaverbeke (CoachSteff). Licensed under
[CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/), a copyleft
license. You may share and adapt this material, including commercially, as long as
you **credit Steff Vanhaverbeke (CoachSteff)**, link to the license, indicate any
changes, and license your derivatives under the same terms. See [LICENSE](./LICENSE). The CoachSteff
name and marks are not part of the licence, see [TRADEMARKS.md](TRADEMARKS.md).

## Author

By Steff Vanhaverbeke. Website: [coachsteff.live](https://coachsteff.live).
Companion to [Handover & Resume](https://github.com/CoachSteff/handover-skills). The patterns in
[PATTERNS.md](PATTERNS.md) come from building real apps with AI coding agents.
