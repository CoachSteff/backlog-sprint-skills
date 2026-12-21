---
name: "Sprint"
description: "Run one sprint against the project's BACKLOG.md: take three to six items, sharpen their done-criteria through four expert lenses, delegate each item to a worker (a Craft Agents session, a headless agent CLI process in Claude Code, Codex, Antigravity, Vibe or Gemini CLI, or a subagent), review the results against the criteria and close them in the backlog. The backlog says what; the sprint says who and how."
alwaysAllow: ["Read", "Bash", "Write", "Edit"]
requires: "The backlog skill. Full mode: Craft Agents session tools (spawn_session, list_sessions, get_session_info, set_session_labels, set_session_status, send_agent_message). CLI mode: a shell and at least one agent CLI (claude, codex, agy, vibe or gemini), driven by cli-worker.sh beside this file. Light mode: a harness subagent tool such as Claude Code's Agent tool."
---

# Sprint: Plan, Delegate, Review, Close

A sprint is one round of execution against the backlog. You pick a handful of items, hand each
to a worker, check what comes back against the item's criteria, and close it in the backlog.
You are the sprint lead: you plan, delegate, review and close. You build only what is too small
to be worth a worker of its own.

Three skills, three jobs, no overlap:

| Skill | Owns |
|---|---|
| `backlog` | **what**: the list in `BACKLOG.md`, its IDs, criteria, priorities and evidence |
| `sprint` | **who and how**: picking items, workers, review, closing items |
| `handover` / `resume` | **the session boundary**: the baton to the next session |

**The backlog is your only list.** You keep no task list of your own, in chat or in a file.
Nothing is delegated that is not a backlog item. New work goes into the backlog first, through the
`backlog` skill's format, and only then into a sprint.

**Fixed scope, not fixed time.** A sprint is three to six items. Work discovered during the
sprint goes into the backlog, not into this sprint.

**Bigger work gets layers.** The `sprint-lead` skill wraps these steps as the lead of one sprint,
and can split a big sprint into lanes, each run by a **sprint session** running this skill under the lead (next
section). Above several leads sits the `sprint-orchestrator` skill.

## As a sprint session

When your brief says you run lane `<letter>` of a lead's sprint, you run steps 0 to 5 for your
lane's items with these differences. The lead keeps the jobs that need one owner per project.
This needs full or CLI mode: a subagent cannot reliably start subagents of its own.

| Step | Changes to |
|---|---|
| 0 | The brief's project facts were verified by the lead today; use them, and report one that fails instead of re-verifying all of them. |
| 1 | No intake, no picking, no groom: your items are in the brief. Sharpen them through the four lenses, then **send** the sharpened criteria to the lead with `send_agent_message`; do not edit `BACKLOG.md`. Post your lane plan and carry on. |
| 2, 3 | Unchanged. You are the parent: `parent::<your id>` on your workers. |
| 4 | Unchanged, plus in each brief: the worker pushes its branch or opens a pull request and never merges it. Send each `Sprint:` line to the lead instead of writing it. |
| 5 | A pass is not a close: send the lead `ready to merge: <ID> <PR or branch>` with your evidence per criterion. The lead merges, ships, checks it live and closes it. A fail goes back to the worker as usual; the attempt count goes to the lead. |
| 6 | No release, no worktree cleanup, no backlog. Findings go to the lead as proposed items (title, why, `Done when`). When every item of the lane is ready to merge or blocked, post a short lane review and `set_session_status("needs-review")` on yourself. |

A seam named in your brief comes first: the item that ships it goes to the lead before the items
that build on it. Never invent your own version of a shared type, table or contract.

## Three modes

| | Full mode (Craft Agents) | CLI mode (any harness with a shell) | Light mode (subagents) |
|---|---|---|---|
| Worker | a separate session made with `spawn_session` | a headless `claude`, `codex`, `agy`, `vibe` or `gemini` process started with `cli-worker.sh`, in its own worktree | a subagent made with the harness's subagent tool |
| Visible to the user | yes: each worker is its own session in the sidebar, with labels and status | its log and final message, in the sprint's run dir | no: only its report comes back |
| Review | asynchronous, when a worker sets `needs-review` | when `cli-worker.sh wait` returns | immediate, when the subagent returns |
| Steps | 0 to 6 | 0, 1, 4, 5, 6; step 2 shrinks to the `Sprint:` lines and `git worktree list` | 0, 1, 4, 5, 6 (skip 2 and 3) |

`HARNESSES.md` beside this file maps every Craft Agents tool used below to its equivalent in Claude
Code, Codex, Antigravity, Mistral Vibe and Gemini CLI, with the tested launch lines, the CLI-mode
hand-back paragraph for the brief, and the traps. Outside Craft Agents, CLI mode is the default for
code items: each worker is a real process with its own worktree, any harness and model can be a
worker, and it nests, so lanes work too.

Detect the mode from your tools: `spawn_session` available means full mode; a shell means CLI
mode. With neither a shell nor a subagent tool, do step 1 (plan), post it, and stop.

---

## Step 0. Ground yourself

1. Read the project's `CLAUDE.md` / `AGENTS.md` / README, and the `backlog` skill if you have
   not this session.
2. Full mode: `get_session_info()` with no arguments, for your session id, labels, working
   directory and permission mode. Below `allow-all`, your workers will be too (see step 4):
   ask the user to switch this session to Execute before you delegate.
3. Find the project's `BACKLOG.md`. No project, or no backlog home that is obvious from the
   working directory: ask the user once where it belongs. Do not invent one.
4. Full mode, first sprint in this workspace: run the **one-time setup** at the end of this file.

## Step 1. Plan the sprint

1. **Intake.** If the user brought a new request, turn it into backlog items first: one item
   per outcome, added with the `backlog` skill. Then plan from the backlog like any other sprint.
2. **Groom if stale.** If `last_groomed` is more than 14 days old, groom before picking.
3. **Pick** three to six items, from `Doing` (unfinished from an earlier sprint) first, then
   `Ready` in priority order. Never pick from `Open`: an item without criteria cannot be
   reviewed. Skip any item that is outward-facing (sends, publishes, pushes to a remote,
   deploys, spends, contacts anyone) unless the user explicitly put it in this sprint; skip any
   that waits on a decision only the user can make.
4. **Sharpen each picked item through the four lenses.** Each lens must change the item or it
   was done for show:
   1. *The expert gap*: what would a top practitioner add or refuse here?
   2. *Primary material*: the raw inputs, not summaries, and where they live.
   3. *Methods and tools*: the technique, and the skill or source that covers it.
   4. *External criteria*: rewrite `Done when` until every line is checkable by someone who was
      not here: a command that passes, a count that matches a source, a validator, a thing you
      can see.
   Write the sharpened criteria back into the item, through the `backlog` skill.
5. **Post the sprint plan** in chat: a one-line sprint goal, then the items with IDs and
   criteria. If your permission mode lets you act without asking, carry on; otherwise wait for
   the user's go-ahead.

## Step 2. Survey the sessions (full mode)

Before you spawn anything, find what already exists. Duplicating a live worker is the most
common mistake.

1. `list_sessions` with `search` for the item IDs and two or three keywords of each item, then
   with open statuses (`todo`, `in-progress`, `needs-review`, `blocked`, `changes-requested`),
   and with `label` set to the project's `project::` value.
2. `get_session_info` on every plausible match: labels, status, `parentSessionId`, `task`.
3. Sort each match:
   - **Adopt**: live work on a picked item. It becomes that item's worker; no new spawn.
   - **Feed**: finished work whose result an item needs. Cite it in the worker brief.
   - **Duplicate**: overlaps a session you adopt or spawn. Mark it, do not spawn the overlap.
   - **Unrelated**: ignore.

`list_sessions` sees only this workspace. If the project plausibly lives in another workspace
too, say so in the review rather than assuming the room is empty.

## Step 3. Labels and relations (full mode)

| Label | Meaning |
|---|---|
| `project::<slug>` | the project the backlog belongs to. One kebab-case slug per project, reused |
| `parent::<sprint session id>` | relates a session to this sprint. Mirrors `parentSessionId` for spawned workers; the only link there is for adopted ones |
| `priority::<1-3>` | copied from the item's `P1`-`P3` |
| `attempt::<n>` | review round of a worker, starting at 1 |

Worker sessions are named after their item: `B-005 Fix the delete crash`. The ID in the name is
what ties a session to the backlog.

A label the workspace does not define is silently dropped. If one is missing, run the one-time
setup below; do not carry on as if it were there.

- `set_session_labels` **replaces** the whole list. Read the current labels with
  `get_session_info` first and write back the union, so you never drop a label someone else set.
- Write at most six label changes per minute; the app throttles bursts.
- Label yourself first with `project::<slug>`.
- **Spawned workers** are related by the app: `spawn_session` sets `parentSessionId` and the
  sidebar files them under you. Pass `project::<slug>`, `parent::<your id>` and
  `priority::<n>` in `labels`.
- **Adopted sessions** cannot be re-parented. Relate them with `parent::<your id>` and
  `project::<slug>`, rename nothing, and `send_agent_message` them: who you are, the item ID and
  its criteria, and that they hand back by setting `needs-review` or `blocked`.
- **Duplicates** get `project::<slug>` and a message pointing them at the session that carries
  the item. Never close or archive a live session: closing is the user's call.
- **Statuses** you may set are open ones: `todo`, `in-progress`, `needs-review`,
  `changes-requested`, `blocked`, `backlog`. Never `done` or `cancelled`.

## Step 4. Delegate

For each picked item without an adopted worker, start a worker with the brief below, complete.
The worker sees nothing of this conversation.

- **Full mode:** `spawn_session` with `name` `<ID> <item title>`, the labels above, only the
  `enabledSourceSlugs` the item needs, and
  `permissionMode` `allow-all` (Execute). A worker runs unattended; in `ask` or `guarded` it
  stops at the first permission prompt and the sprint stalls until the user clicks Allow. The
  brief's hard limits and the separate worktree are the guard rails. A spawned session can be
  no looser than the one that spawns it, so the lead must itself run in Execute: check
  `permissionMode` in `get_session_info` at step 0, and if it is lower, ask the user to switch
  before delegating. A code item gets its own git worktree, made first
  (`git worktree add ../<repo>-<id> -b <id>`) and passed as `worktreePath`; the worker starts in
  Coding mode there, so parallel workers never collide. Any other item gets `workingDirectory`.
  Needs Craft Agents 0.16.3 or later: before it, Coding-mode sessions could not set their
  status or message other sessions. On an older app, pass the worktree as `workingDirectory`
  with `codingMode: false` instead.
- **Light mode:** one `Agent` call per item. Run independent items in parallel; run items that
  touch the same files one after another.

```
You are a worker for sprint <your session id or "light">, project <slug>, item <ID>.
Do not delegate further.

Goal: <the item title as one outcome>
Context: <paths, ids, links, decisions already made; nothing that says "as discussed">
Primary material: <what to read first, where it lives>
Method: <the method or skill to use>
Done when (each must pass; report each line):
  1. <criterion from the backlog item>
  2. <...>
Out of scope: <what not to touch>
Hard limits: nothing outward-facing (no email, post, publish, remote push, deploy, spend,
contact) unless this brief explicitly allows it. Never delete. Do not edit BACKLOG.md; the
sprint lead closes the item.
Hand back: what you produced, where it lives, and your result per criterion.
<full mode only:> Then set_session_status("needs-review"). If blocked on a decision or missing
input, post what you need and set_session_status("blocked"). Load both tools first with
ToolSearch "select:mcp__session__set_session_status,mcp__session__send_agent_message".
If they are not available, say so in one line and end your turn with the hand-back note as
your final message; the sprint lead reads it. Never guess a recipient with SendMessage.
In any message to another session, name a skill in plain words; never write a skill mention
in square brackets.
```

Then record the link in the backlog: move the item to `Doing` and add one line,
`- Sprint: <your session id> · worker: <worker session id or "subagent"> · attempt: 1`. Commit
the backlog. That line lets you, or a session after compaction, rebuild the sprint from the file
instead of from memory.

### Arm the watchdog (full mode)

The hand-back only wakes you if the worker manages to hand back. A worker that stalls, crashes or
stops on an error never rings. So right after you spawn, arm **one** watchdog for yourself: a
one-off scheduled agent run, with whatever scheduler your setup has, that checks all your children
and messages you as soon as one needs you. If nothing needs you yet, it schedules itself again
(every 30 minutes is a good default) and stays silent; after a set number of tries (say eight) it
reports the run stuck. One per parent, never one per child: every watchdog run is an agent
session, and a tree full of them loads the machine.

Its prompt, filled in:

```
Watch the child sessions of session <your id> in workspace <this workspace>:
<child id> (<item ID or lane>), <child id> (<...>), ...
For each, call get_session_info (status) and read the last line of
~/.craft-agent/workspaces/<this workspace>/sessions/<child id>/session.jsonl.
The work counts as done, so report it, as soon as any child needs its parent: its status is
needs-review or blocked; or it ended its turn without setting either, which shows as a last
line of type assistant with isIntermediate false (isActive stays true for an idle session,
so do not use it); or it is still working but its session.jsonl has not changed for 30
minutes; or that file ends in an entry with "type":"error". Report each such child: id, which case, and its last assistant line.
A child that is still working and wrote in the last 30 minutes is fine: that is not done yet.
Name skills in plain words in your report, never as a mention in square brackets.
Report to session <your id> with send_agent_message. If nothing needs reporting, schedule
this same check again in 30 minutes and stop without messaging anyone.
```

Keep one armed: it stops after it reports, so handle what it found and arm a fresh one with the
children still running; cancel it when every child is back. Without any scheduler, say so in
your plan and rely on the idle check on every return (step 5).

### Messages between sessions

A brief, a hand-back and every `send_agent_message` arrive in the other session as a user
message, and Craft Agents reads a square-bracket skill mention in any user message as a skill
call. If no skill has that slug, it rejects the whole turn: the session never sees the message
and stops with `Skill(s) not found`. This has happened with a brief, and with a hand-back that
only quoted the pattern. So in anything you send, name a skill in plain words ("the sprint
skill", "/sprint"), and when you quote the syntax, describe it instead of writing it. A session
that went quiet right after a message reached it: look for a `"type":"error"` entry at the end of
its `session.jsonl` first.

## Step 5. Review

**Full mode:** do not poll. Workers ring the bell by setting `needs-review` or `blocked`; the
user or an automation brings you back. Then read the `Doing` items of this sprint from
`BACKLOG.md`, and `get_session_info` each worker. Status comes from the tool at that moment,
never from memory. A worker still `todo` or `in-progress` whose
`~/.craft-agent/workspaces/<workspace>/sessions/<worker id>/session.jsonl` ends in a final
`assistant` line (`isIntermediate: false`) finished without ringing. Do not go by `isActive`:
it stays `true` for a session that has finished its turn. That last line is its hand-back,
and its work is on its branch. Set it to `needs-review` yourself and review it like any other.
**Light mode:** review each subagent's report as it returns.

1. **Handed back:** re-run every criterion yourself where it is checkable.
   - Pass on every line: close the item through the `backlog` skill's `done` mode, with the
     evidence and the commit.
   - Fail: send it back naming exactly the failing criterion, and raise the attempt count in
     the backlog line. Full mode: `set_session_status(<id>, "changes-requested")`,
     `attempt::<n+1>`, and `send_agent_message`. Light mode: a new `Agent` call with the
     original brief plus what failed. Never loosen a criterion so it passes.
   - Third failed attempt: stop. Move the item to `Blocked` with what failed, set the worker to
     `blocked`, and list it as a question for the user.
2. **Blocked:** resolve it from the repo, the docs, a source or another worker's output if you
   can. What only the user can answer goes to `Blocked` in the backlog and becomes a question.

## Step 6. Close the sprint

The sprint ends when every picked item is done or blocked, or when the context gets heavy.

1. Anything you learned along the way that is new work goes into the backlog as an item.
2. Items still in progress stay in `Doing` with their sprint line, so the next sprint picks them
   up first.
3. **Sprint review**, in the user's language. Lead with what it means in two or three sentences,
   then one table: item, worker, relation (spawned, adopted, subagent), status (running, done,
   stuck), result or next step, checked live, "unknown" if you could not. Then what you
   reorganised (labels, relations), one line each, and the questions for the user, numbered,
   plain language, options spelled out, or "none".
4. If the work continues in a fresh session, run the `handover` skill
   ([handover-skills](https://github.com/CoachSteff/handover-skills)); its next steps cite
   backlog IDs rather than copying items.

---

## One-time setup (full mode)

Craft Agents ships with the statuses `backlog`, `todo`, `needs-review`, `done` and `cancelled`,
and with no labels. A sprint needs a few more. Check once per workspace; add only what is
missing; tell the user what you added.

1. **Labels**, in the workspace's `labels/config.json`, each with a `valueType`:
   `project` (string), `parent` (string), `priority` (number), `attempt` (number). Without a
   `valueType` a label cannot hold a value and `project::my-app` is dropped.
2. **Statuses**, in the workspace's `statuses/config.json`, category `open`:
   `in-progress`, `blocked`, `changes-requested`.
3. Prefer the `craft-agent label` CLI or the app's settings over editing JSON. Read the app's
   `labels.md` and `statuses.md` docs before you touch either file, and run
   `config_validate` afterwards.

If you cannot add them (no write access, or the user declines), run the sprint anyway with what
exists: skip missing labels, use `needs-review` for every hand-back and `todo` for work sent
back, and say so in the sprint review.

## Do not

- Do not keep a list outside the backlog, or delegate work that is not a backlog item.
- Do not pull new work into a running sprint; it goes into the backlog.
- Do not spawn a worker that already exists; survey first.
- Do not overwrite a label list you did not read first.
- Do not close or archive live sessions.
- Do not close an item without evidence on every criterion, or report a status from memory.
- Do not let a worker take an outward-facing action its brief does not explicitly allow.
- Do not write a skill mention in square brackets in any message to another session.
- As a sprint session, do not edit the backlog, merge to the default branch, ship or release.

---

Designed by CoachSteff (Steff Vanhaverbeke). CC BY-SA 4.0: credit Steff Vanhaverbeke (CoachSteff)
and share adaptations under the same licence. Source: https://github.com/CoachSteff/backlog-sprint-skills
