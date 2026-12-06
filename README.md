# Backlog & Sprint: Planning Skills for AI Agents

A pair of skills for Claude Code and Craft Agents that give a project one honest list of work
and a disciplined way to get through it. The backlog says **what** still has to be done; the
sprint says **who** does it and **how** you know it is really done.

Two skills, one contract:

| Skill | Command | What it does |
|---|---|---|
| **Backlog** | `/backlog` | Keeps `BACKLOG.md` in your project: captures items with hard "done when" criteria, grooms them, and closes them only with evidence. |
| **Sprint** | `/sprint` | Takes three to six items from the backlog, sharpens their criteria, hands each to a worker, checks the result against the criteria and closes the item. |

They are the natural next step after [Handover & Resume](https://github.com/CoachSteff/handover-skills),
which carry a session across a boundary. Together the three answer three different questions:

| Question | Skill |
|---|---|
| What still has to be done? | `/backlog` |
| Who does it, and is it really done? | `/sprint` |
| How does the next session pick up where this one stopped? | `/handover` and `/resume` |

## Why bother

Work you agree on in a chat disappears when the chat closes. And an AI agent is far too quick to
say "done": it reports success on its own word. These skills fix both. Every piece of work lands
in one file in the repo, and an item only closes when every one of its criteria has been checked
against reality: a test that passes, a page you can see, a number that matches.

## How it fits together

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/how-it-works.dark.png">
  <img src="assets/how-it-works.light.png" alt="You ask the /backlog skill, which writes BACKLOG.md, the one list. The /sprint skill takes its ready items and briefs workers, one item per worktree. The workers' checks prove the work and go back to BACKLOG.md as evidence. PATTERNS.md guides both skills, and /handover cites backlog IDs for the next session." width="100%">
</picture>

You bring the ideas and take the decisions. The `/backlog` skill turns them into items in
`BACKLOG.md`, the one list. `/sprint` takes the items that are ready and briefs one worker per
item, each in its own worktree. Workers prove their work with checks anyone can rerun, and an
item only closes in `BACKLOG.md` with that evidence. New work found along the way goes back into
the backlog. [PATTERNS.md](PATTERNS.md) is the working agreement behind both skills, and
`/handover` hands the next session the backlog IDs instead of a copy of the list.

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

Drop both folders into your agent's `skills/` directory:

- **Claude Code:** `~/.claude/skills/` (global) or `.claude/skills/` (per project)
- **Craft Agents:** your workspace's `skills/` folder

```
skills/
├── backlog/
│   ├── SKILL.md
│   └── icon.svg
└── sprint/
    ├── SKILL.md
    └── icon.svg
```

`/backlog` needs only `git` and a shell. `/sprint` runs in two modes:

- **Craft Agents (full mode):** every worker is a separate session you can see in the sidebar,
  linked to the sprint with labels. The first sprint in a workspace offers to add the few labels
  and statuses it needs.
- **Claude Code (light mode):** workers are subagents inside your session. Same planning, same
  review, but you only see their reports.

## License

© 2026 Steff Vanhaverbeke (CoachSteff). Licensed under
[CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/), a copyleft
license. You may share and adapt this material, including commercially, as long as
you **credit Steff Vanhaverbeke (CoachSteff)**, link to the license, indicate any
changes, and license your derivatives under the same terms. See [LICENSE](./LICENSE).

## Author

Designed by CoachSteff (Steff Vanhaverbeke). Website: [coachsteff.live](https://coachsteff.live).
Companion to [Handover & Resume](https://github.com/CoachSteff/handover-skills). The patterns in
[PATTERNS.md](PATTERNS.md) come from building real apps with AI coding agents.
