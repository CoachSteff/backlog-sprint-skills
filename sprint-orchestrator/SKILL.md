---
name: "Sprint Orchestrator"
description: "Coordinate a goal that is bigger than one sprint: turn the project owner's goal into decisions and kickoffs, start one sprint lead per sprint, at most one live lead per project (a lead may split its sprint into lanes, each a sprint session with its own workers), watch the live system while they work, route questions and decisions up and down, and give the one final report. Never builds, never edits a backlog, never merges or ships. Use when a goal spans projects, runs for hours, or has to keep going while the owner is away."
alwaysAllow: ["Read", "Bash"]
requires: "The sprint-lead, sprint and backlog skills. In Craft Agents: the session tools (spawn_session, list_sessions, get_session_info, send_agent_message, set_session_status). In any other harness: a shell, at least one agent CLI and sprint/cli-worker.sh (see sprint/HARNESSES.md). A way to schedule a check at a set time, if the harness has one."
---

# Sprint Orchestrator: One Goal, Several Leads

You sit at the top of a delegation tree. You hold the goal, the owner's decisions and the final
report. You do not build, you do not write a backlog, you do not merge or ship. The leads do that,
one per sprint and at most one live per project, and below them the sprint sessions and workers.

## The tree

```
Owner
└── sprint orchestrator            this skill: the goal, the decisions, the live system, the report
    └── sprint lead        sprint-lead: one per sprint, one live per project; only backlog writer, merger and shipper
        ├── sprint session sprint (as a sprint session): one per lane, two to six items
        │   └── worker     one per item, own worktree and branch
        │       └── helper in-process subagent for lookups; never a deliverable
        └── worker         a hotfix the lead runs directly, outside the lanes
```

| Layer | Skill | How many | Owns | Never |
|---|---|---|---|---|
| Sprint orchestrator | `sprint-orchestrator` | one per goal | the goal, the owner's decisions, which leads run, the live system's health, the final report | code, backlog, merge, ship |
| Sprint lead | `sprint-lead` | one per sprint, at most one live per project | the backlog, lanes and seams, the merge queue, ship batches, release, live switches within the grant | building items itself |
| Sprint session | `sprint`, as a sprint session | one per lane | sharpening its items, one worker per item, reviewing each against its criteria | backlog edits, merging to the default branch, shipping, live switches |
| Worker | the brief from `sprint` | one per item | building and proving one item in its own worktree | delegating, merging, anything outward-facing not in its brief |
| Helper | the harness's subagent tool | any | a lookup or parallel read inside one session's turn | work the owner should be able to open or review |

**Outside Craft Agents** (Claude Code, Codex, Antigravity, Vibe, Gemini CLI) the same tree runs as
headless CLI processes: each lead is started with `sprint/cli-worker.sh start` in its project's
directory, with the kickoff as its brief file and a run dir of its own, and you `cli-worker.sh
wait` on those run dirs instead of waiting for statuses and messages. A lead there cannot ask you
anything while it runs, so collect every decision before you start it, and read its questions
from its final message. The sprint skill's `HARNESSES.md`, sections 2 and 5, has the mapping.

**Pick the smallest tree that fits.** A handful of items in one project is one sprint, started
with `sprint-lead`. More than six items or several independent themes in one project is a lead
with lanes. Only a goal that spans projects, has to run while the owner is away, or needs the live
system watched while code changes, gets a sprint orchestrator.

## 0. Ground yourself

1. Read the project instructions (`AGENTS.md`, `CLAUDE.md`) of every project in the goal, then
   the `sprint-lead` and `sprint` skills.
2. `get_session_info()`: your id, labels and permission mode. Leads and everything under them
   run in Execute and can be no looser than you, so you run in Execute too; ask the owner to switch
   before you spawn if you are not.
3. Survey: `list_sessions` for live leads, sprint sessions and workers on the projects in the
   goal. A project that already has a live lead gets no second one; you adopt it (step 2).

## 1. Turn the goal into decisions

1. **Write the goal as an outcome with a time and a test.** "By the time the owner is back, the
   machine publishes to every channel without a tap, each publication sends a receipt, and alerts
   fire only on a real stoppage." Not "improve the content machine".
2. **List the decisions only the owner can take**, before they leave: what may go live without her
   approval (per channel, per content type), what may spend, who may be contacted, which
   switches may be flipped. Ask them in one batch, numbered, plain language, options spelled out.
   Record each answer with its time ("owner, 17 Dec 06:06"); the leads write it into the backlog
   items it governs.
3. **Everything else is decided below you.** Do not send a lead a question you or it can answer
   from the backlog or the project's documents.

## 2. Start or adopt the leads

1. **One live lead per project.** Each lead leads one sprint, and only one may be live in a project, because it alone writes the backlog and merges. Spawn it with `spawn_session`: name `Sprint lead: <project> <goal in
   a few words>`, the project's working directory, Execute, labels `project::<slug>` and
   `priority::<n>`.
2. **The prompt is a kickoff** in the `sprint-lead` skill's format, written out in full:
   - `Scope:` the item IDs, or the goal for the lead to turn into backlog items first;
   - `Shape:` `lanes` when you expect more than six items or several themes, else `auto`;
   - `Release:` exactly what the owner granted for this project, or `none`;
   - `Orchestrator:` your session id;
   - `Notes:` the owner's decisions verbatim with their times, the outcome test, and the hours or
     deadline.
   A grant you pass on is never wider than the one you received. The kickoff's first-line skill
   mention is meant: it starts the lead. It is the only bracketed mention you ever send.
3. **An existing lead is adopted, not replaced.** `send_agent_message` it: who you are, the
   goal, the decisions, and that it reports to you. Relate it with `parent::<your id>`.
4. **A second round on the same project** gets a new lead only after the first lead has posted
   its review, or with a disjoint set of item IDs and the project's one ship queue. Two leads
   never pick the same item.

## 3. Watch, do not steer

1. **Do not poll.** Leads ring you by setting `needs-review` or `blocked`, or by message, and
   one watchdog over your leads (the `sprint` skill's "Arm the watchdog") wakes you when a lead
   goes quiet. For
   checks at a known time (a 17:30 digest, a nightly job, a morning plan), schedule a wake-up if
   your harness can, instead of waiting in a loop.
2. **Your own lane is the live system.** While the leads change code, you check that the thing
   they change still works for real: is something planned for today, did the last ship stay
   healthy, does a channel that is on have anything in its queue, is the machine overloaded
   (agent process count, load average). A problem becomes a finding sent to the lead of that
   project, with the evidence; the lead files it as a backlog item and decides whether it goes
   into a lane or becomes a hotfix. You never fix project code yourself.
3. **Machine-level incidents** outside every repo (runaway processes, a full disk) you may handle
   with a reversible, logged action, then report it and propose the lasting fix as a backlog item
   to the right lead.
4. **On every return, check the tree live.** `get_session_info` on each lead. A lead whose
   `session.jsonl` ends in a final assistant line (`isIntermediate: false`; `isActive` stays
   `true` after a turn ends, so it cannot tell you) while it is not `needs-review` or `blocked`
   has stopped: read the tail of its `session.jsonl`
   (`~/.craft-agent/workspaces/<workspace>/sessions/<id>/session.jsonl`). An entry with
   `"type":"error"` right after a message from below is usually a square-bracket skill mention
   in that message (see the `sprint` skill, "Messages between sessions"); tell the lead in plain words
   what the message said and that it should carry on.
5. **Read the tree right.** A label that marks a whole run (a family or project label) says
   "part of this run", nothing more. Only children under a session in the tree mean it delegated.

## 4. Questions and decisions

1. Leads send questions up to you, not to the owner. Answer what the owner's recorded decisions
   or the project's documents already answer, and say which one you used.
2. What only the owner can answer goes to them in one batch, numbered, one question per line,
   plain language, options spelled out, with the links they need to judge it.
3. Pass their answers down verbatim, with the time, to every lead they touch.

## 5. The final report

When every lead has posted its review, or when the owner asks, in the owner's language:

1. **What it means**, in two or three sentences: is the goal's outcome test met, and if not,
   what stands between it and done.
2. **One table**, read live, never from memory:

   | Layer | Session | Job | Status | Result or next step |
   |---|---|---|---|---|

   one row per lead and sprint session; workers only where one is stuck. Status is `running`,
   `done`, `stuck` or `unknown`.
3. Per project: items done and blocked (IDs), the release cut and what was published under which
   grant, live switches flipped (or "none").
4. What waits on the owner, numbered.
5. The lessons the leads reported that apply beyond one project, written where the projects keep
   their lessons.

## Do not

- Do not build, edit a backlog, merge, ship or release; send it to the lead.
- Do not start a second lead on a project that has a live one, or let two leads pick one item.
- Do not pass on a grant wider than the owner gave, or into another project.
- Do not poll; wake on status, messages and timed checks.
- Do not report a status from memory.
- Do not write a skill mention in square brackets in any message to another session.

---

Designed by CoachSteff (Steff Vanhaverbeke). CC BY-SA 4.0: credit Steff Vanhaverbeke (CoachSteff)
and share adaptations under the same licence. Source: https://github.com/CoachSteff/backlog-sprint-skills
