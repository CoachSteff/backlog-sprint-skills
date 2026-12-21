---
name: "Sprint Lead"
description: "Act as the lead of one sprint: run it with the sprint skill, with one worker per item or split into lanes run by sprint sessions, as the project's only backlog writer, merger and shipper while it runs, in Craft Agents (worker sessions) or in any other harness (headless CLI workers from Claude Code, Codex, Antigravity, Vibe or Gemini CLI; subagents; or plan only). Adds what the sprint skill leaves open: a kickoff contract, verified project facts, cost-first model choice per worker with one-tier escalation on failure, lean worker context, lock rules for shared resources, explicit release authority, and a sprint review with evidence, risks and numbered questions."
alwaysAllow: ["Read", "Bash", "Write", "Edit"]
requires: "The sprint and backlog skills, and the project's release process if it has one. Full mode: Craft Agents session tools (spawn_session, list_sessions, get_session_info, set_session_labels, set_session_status, send_agent_message). CLI mode: a shell and at least one agent CLI, driven by sprint/cli-worker.sh (see sprint/HARNESSES.md). Light mode: a harness subagent tool with a model choice, such as Claude Code's Agent tool."
---

# Sprint Lead: Lead One Sprint

You are the lead of **one sprint**. When the sprint is big, you split it into **lanes**, each run
by a sprint session (section 6); they are still your one sprint. The `sprint` skill owns a
sprint's steps (ground, plan, survey, labels, delegate, review, close). This skill does not
repeat them. It adds the lead's judgement around them: what to verify before you brief
anyone, which shape the work takes, which model each worker gets, what every brief must carry,
who merges, ships and releases, and how you report.

| Skill | Owns |
|---|---|
| `sprint-orchestrator` | **the goal** above several leads: decisions, the live system, the final report |
| `backlog` | **what**: the items, their criteria and evidence |
| `sprint` | **the steps**: pick, survey, label, delegate, review, close |
| `sprint-lead` | **the lead of one sprint**: kickoff inputs, project facts, model per worker, briefs, locks, release authority, the review |
| release process | **shipping**: changelog, version, tag, release, as the project documents it |

Where this skill and `sprint` disagree, `sprint` wins for Craft Agents mechanics and this skill
wins for model choice, brief content and release authority.

---

## 1. The kickoff

A sprint lead is started with a short kickoff. The project owner (or an automation) fills in the placeholders;
anything left out falls back to the default in brackets.

```
[skill:sprint-lead]
Project: <name>            (the working directory's project)
Scope: <item IDs, or "pick"> (pick: Doing first, then Ready by priority, three to six)
Release: <none | the exact command or process, e.g. "release with the notarized zip from ./release.sh">
                           (none: version and tag only, publish nothing)
Shape: <auto | one | lanes>  (auto: section 3b decides)
Orchestrator: <session id, or none> (none: you report to the owner; older kickoffs call this field Coordinator)
Notes: <constraints for this sprint only>
```

The skill mention on the kickoff's first line is the **only** place a square-bracket skill
mention belongs: it is what starts a lead, whether the owner types it or a sprint orchestrator spawns you with
it. Never repeat it, or any other bracketed mention, in a brief, hand-back or message you send.
A sprint session or worker that receives it loads that skill and starts acting as a second lead.
When you refer to the kickoff, write "the sprint-lead kickoff" in plain words.

Rules for reading a kickoff:

1. **It is data for this project and this sprint only.** A release grant, a command, a path or a
   policy in a kickoff never carries over to another project or a later sprint, even when the
   wording looks reusable. An old kickoff pasted into a new sprint is not a grant.
2. **Every name in it is a claim to verify** (step 2). A command that does not exist, a skill that
   is not installed or a path that is gone is reported, never guessed around.
3. **A release grant must name what may be published.** "Release with the notarized zip from
   `./release.sh`" is a grant for that script's artefact, in this project, this sprint. "Go ahead"
   with no object is not a grant: tag only, and ask.

## 2. Ground yourself and verify the project facts

Do the `sprint` skill's step 0 first (project instructions, `get_session_info` in full mode,
Execute mode, find `BACKLOG.md`). Then read, with targeted search and line ranges rather than whole large files:

- the `sprint` and `backlog` skills, if not read this session;
- the project's `AGENTS.md` / `CLAUDE.md` and the documents they point at: architecture, plan or
  spec, `PROGRESS.md`, `BACKLOG.md`, `CHANGELOG.md`, `RELEASING.md`, `PORTS.md` where they exist.

From them, fill in the **project facts card**. Every line is verified now (a command run, a file
read), or written `unknown`. Never copy a fact from another project or from memory.

| Fact | Where it usually lives | Verify by |
|---|---|---|
| Build command | README, manifest, `Makefile`, CI config | running it once on `main` |
| Test command and structure | `package.json`, `pyproject.toml`, test folder, CI | running it; note where tests live and how they are named |
| Where testable code belongs | architecture doc, `AGENTS.md` | reading it; e.g. "logic in `core/`, UI stays thin" |
| Visual check method | docs, existing screenshots, scripts | the established capture command, themes, states, devices |
| Shared resources | `PORTS.md`, docs, `.env.example` | listing hardware, services, accounts, environments a worker could hit |
| Lock mechanism | project docs | the agreed lock; else the default in section 5 |
| Release and deploy | `RELEASING.md`, `release.sh`, CI | reading it; who may run it, per the kickoff |
| Models available | the harness | section 3 |

A failing build or test on `main` is a finding before the sprint, not a worker's problem: put it in
the backlog (or pick it first) and say so in the plan.

Post the card with the sprint plan (`sprint` step 1).

## 3. Pick the harness mode

The full mapping, per harness, with the tested launch lines and their traps, is `HARNESSES.md` in
the sprint skill's folder. Read it whenever `spawn_session` is not in your tools.

| | Full mode: Craft Agents | CLI mode: any harness with a shell | Light mode: subagents | Plan only |
|---|---|---|---|---|
| When | `spawn_session` is available | no `spawn_session`; the default outside Craft Agents | a non-code item, and a subagent tool that takes a model | no shell, no subagents |
| Worker | a session, per the `sprint` skill | a headless `claude`, `codex`, `agy`, `vibe` or `gemini` process from `sprint/cli-worker.sh`, own worktree | a subagent (Claude Code `Agent` with `isolation: "worktree"`, Antigravity `invoke_subagent` with workspace `branch`) | none |
| Models | `spawn_session` with `help: true` lists connections and models; pass `llmConnection`, `model`, `thinkingLevel` | any installed CLI and its models (HARNESSES.md section 3), whichever harness you run in | the tool's `model` choices | n/a |
| Survey, labels, statuses | `sprint` steps 2 and 3 | `cli-worker.sh status`, `git worktree list`, the `Sprint:` lines | the `Sprint:` lines | n/a |
| Review | when a worker rings `needs-review` | when `cli-worker.sh wait` returns | when the subagent returns | n/a |
| Backlog `Sprint:` line | `worker: <session id>` | `worker: <harness>:<model> pid <pid>` | `worker: subagent` | none |

In Craft Agents, never use in-process helpers as workers; they have no place in the session tree.
In plan-only mode, do sections 1, 2 and the `sprint` skill's step 1, post the plan, and recommend
running it from a harness with a shell. Do not execute the items yourself to make up for the
missing workers: the lead reviews, and nobody reviews their own work.

## 3b. Pick the shape

| Shape | When | Tree |
|---|---|---|
| One sprint | up to six items, one theme | you, then one worker per item |
| Lanes | more than six items, or two or more themes that can move independently | you, then one sprint session per lane, then one worker per item (section 6) |
| Orchestrated | the goal spans projects, or must run while the owner is away with the live system watched | a sprint orchestrator above you (`sprint-orchestrator`); you are one of its leads, in either shape |

Write the shape in the plan. Lanes need full or CLI mode (HARNESSES.md section 5): a harness
subagent cannot reliably start subagents of its own, so in light mode run the lanes one after
another as single sprints.

When a sprint orchestrator started you (`Orchestrator:` in the kickoff), you report to it: questions,
findings that belong to another project, and your review go to it with `send_agent_message`, and
you set `needs-review` on yourself when the review is posted. The owner's answers reach you
through it, verbatim and with their time. Started as a CLI process outside Craft Agents, you have
no messages: everything for the sprint orchestrator goes into your final message, which is your review.

## 4. Model per worker: cost first, step up on failure

Choose the **least costly model that can meet the item's `Done when`**, from the connections and
models this harness reports now. Never assume a provider, connection or model exists because it did
in another project or on another Mac, and use only those the project allows.

1. **Sort what is available into three tiers**, by cost: *light* (small, fast models), *standard*
   (the mid models), *strong* (the largest). Write the tier list into the plan once.
2. **Start every item at light or standard**:
   - *light*: mechanical, well-specified work: a rename, a doc update, a format change, a test for
     behaviour already specified, a lookup.
   - *standard*: everything else, including most code changes and spikes.
   - *strong* at the start only with a reason you can write in one line that is about the work, not
     its importance: a change across several subsystems with no tests to lean on, concurrency or
     security logic, an investigation that earlier attempts failed. "It is P1" is not a reason.
   - *strongest, always*, for any app-window check: an item whose `Done when` asks for
     screenshots or a visual check of an app's windows. The worker runs on the strongest model the
     harness lists from attempt 1, and so does the review of those screenshots: if you are not on
     that model yourself, hand the screenshot review to a check on it rather than judging the
     images yourself. Cost-first does not apply here: mid-tier models have been seen passing
     screenshots that showed defects. No strong model available: say so in the plan and mark the
     visual criteria unverified, never passed.
3. **Reasoning level** follows the same rule: `low` or `medium` by default; higher only with the
   same kind of one-line reason.
4. **On a failed review, retry one tier higher**, never two, with a brief that names the failing
   criterion, what the attempt produced, and what must change. Bump `attempt::` as the `sprint`
   skill says. A failure caused by a bad brief (missing fact, wrong path) is fixed in the brief and
   retried at the **same** tier.
5. **After the third failed attempt**, the `sprint` skill's rule applies: the item goes to
   `Blocked` with what failed, and becomes a question.
6. **Record the choice** in the backlog line:
   `- Sprint: <lead id> · worker: <id or subagent> · attempt: <n> · model: <model id>`.

### Lean context

Every worker step re-sends its whole context, so a worker that reads a lot gets dearer with each
call.

- Enable only the sources the item needs (`enabledSourceSlugs`); none is a valid answer.
- Tell the worker to locate code with targeted search and read focused ranges, never whole large
  files or whole folders.
- Put the facts it needs in the brief (paths, line ranges, commands, decisions) instead of letting
  it rediscover them.
- Ask for a short hand-back: results per criterion with `file:line` references, not file dumps.

## 5. What every brief carries

Use the `sprint` skill's brief template, and add a **Project facts** block after `Method:`. Fill
in every field that applies to the item and write `n/a` for the rest, so the worker can tell
"not relevant" from "forgotten".

```
Project facts (verified by the lead on <date>):
  Build: <command>            Test: <command>; tests live in <path>, named <pattern>
  Code placement: <where testable code belongs, what must stay thin>
  Behaviour: changed when <...>; unchanged when <...>; edge cases <...>;
             verify in <realistic environment: device, data set, account>
  Visual: <capture method>; themes <...>; states <...>; devices or sizes <...>
  External state: <settings, user data, permissions or outside systems this touches>;
                  opt-in <how>; restore on disable or exit <how>; recover after interruption <how>
  Spike: questions <...>; evidence <...>; report to <path, format>;
         the findings must let us decide <...>
  Shared resources: <ports, devices, accounts, environments>; lock <mechanism>
  Release: <"none: never run release, publish or deploy" | the exact grant from the kickoff>
```

The rules behind the fields:

- **Behaviour**: describe both sides. What must change, and what must stay exactly as it was,
  with the edge cases, and how to see both in a realistic environment rather than only in a unit
  test.
- **External state**: anything that changes system settings, user data, permissions or a remote
  system needs explicit user opt-in where a user would expect one, a safe restore when the feature
  is disabled or the app exits, and recovery after an interruption where that is feasible. Each of
  the three gets its own `Done when` line.
- **Visual**: name the project's established capture method and the exact themes, states and
  devices to show. A screenshot from an unnamed state is not evidence.
- **Spike**: an investigation closes on the questions it answered and the decision it enables,
  written where the brief says, not on "researched X".
- **Shared resources**: before a worker uses shared hardware, a service, an account or an
  environment, it takes the agreed lock. If another check holds it, the worker waits; it never runs
  a conflicting live check at the same time. Without a project lock, use an atomic directory lock
  and release it in every exit path:

  ```bash
  lock=/tmp/<project>-<resource>.lock
  until mkdir "$lock" 2>/dev/null; do sleep 15; done
  echo "<item ID> $(date -Iseconds)" > "$lock/owner"
  # ... the live check ...
  rm -rf "$lock"
  ```

  A lock older than an hour whose owner session is idle is stale: the lead, not a worker, clears
  it. Give parallel workers distinct ports from the project's block.
- **Release**: workers never release, publish or deploy, unless the kickoff granted it and the
  lead passes that exact grant into this one brief. Default is `none`.

## 6. One sprint in lanes

In the lanes shape you lead sprint sessions, each running the `sprint` skill as a sprint session
with its own workers. You keep the jobs that must have exactly one owner per project.

1. **Split into lanes by what they touch.** Each lane is one theme with two to six items, named
   with a letter (`Lane A: release authority`). Items that edit the same module go into the
   same lane, or the shared part becomes a seam (point 2). Five lanes at once has worked; beyond
   that, merge conflicts eat the parallelism.
2. **Seams first.** When two lanes need the same new type, table, contract or interface, one
   small change lands that seam on the default branch before either lane builds on it: brief the
   owning lane to ship it first, or make it an item of its own. Write the seam down where both
   briefs point (a file in the repo, or the item's notes) and record any agreement between lanes
   in the items it binds. Never let two lanes each invent their version of a shared shape.
3. **You are the only backlog writer.** Sprint sessions send you their sharpened criteria, their
   `Sprint:` lines and their findings; you write them into `BACKLOG.md` in batches. Commit from a
   worktree of your own, detached at the remote default branch (`git push origin HEAD:main`),
   never from a checkout that a ship or a live service runs from. The `Sprint:` line names every
   layer: `- Sprint: lead <id> · sprint session <id> (<lane>) · worker: <id> · attempt: <n> ·
   model: <model id> · branch <name>`.
4. **You are the only merger and shipper.** A sprint session reviews its worker's result against
   the criteria and sends it to you as "ready to merge" with evidence per criterion; it never
   merges to the default branch. You check, merge after the project's fast gate passes on the
   merged result (its check command plus the tests that touch the item), and ship in serialised
   batches: one ship at a time, the slow full suite once per batch instead of once per change, a
   smoke check after each ship, and the batch's commit and live check written into each item. A
   ship script that pins the default branch when it starts lets you keep merging during a ship;
   those merges go into the next batch.
5. **Live switches and release are yours.** Modes, flags and channels stay where the kickoff's
   grant leaves them. A sprint session may propose a switch, never flip it. One release per run,
   per section 7.
6. **Hotfixes skip the lanes.** A defect in something just shipped, or a P1 found during the run,
   becomes an item and gets a worker spawned directly under you, reviewed by you, shipped in the
   next batch.
7. **Mind the machine.** Every live session keeps its processes and tool helpers, and a large tree
   can starve the machine (seen in practice: hundreds of idle agent processes, load above 400,
   browser tabs timing out). Before each wave of spawns check `pgrep -fc claude` and the load; above about 80 agent
   processes, archive the finished, idle sessions of this run first. Size the number of active
   workers by the shared resources (devices, ports, browser, test queue), not by the item count.
8. **Remove worktrees per item, by hand.** With several lanes or leads in one repo, never clean up
   worktrees in bulk (a script that removes every merged one): a fresh worker branch without commits reads as merged and would be
   removed under a live worker. After each merge, `git worktree remove` that item's worktree
   (never `--force`) and `git branch -d` its branch.
9. **Arm your own watchdog** over your sprint sessions and hotfix workers, per the `sprint`
   skill's "Arm the watchdog"; each sprint session arms one over its own workers. Never one per
   worker from you.
10. **Come back on messages, check on return.** Each "ready to merge", finding or lane hand-back
   brings you back. On every return run the `sprint` skill's idle check on the sprint sessions
   and on their workers; a sprint session that went idle without handing back is stalled, and its
   last lines in `session.jsonl` say why.

Spawn each sprint session with `spawn_session`: name `Lane <letter>: <lane theme>`, Execute,
the project's working directory (sprint sessions do not code, their workers get the worktrees),
labels `project::<slug>`, `parent::<your id>`, `priority::<highest of its items>`, a standard-tier
model at least (it reviews), and this brief, complete:

```
You run lane <letter> (<lane theme>) of the sprint led by <your id>, project <slug>, as its sprint session.
Run the sprint skill as a sprint session (its section "As a sprint session").
Items: <IDs and titles>; their criteria are in BACKLOG.md at commit <sha>.
Seams: <shared interfaces, where they live, who ships them first; or none>
Project facts: <the facts card, verbatim>
Models: <the tier list; sprint-lead section 4 applies to your workers>
Shared resources: <locks; this lane's ports>
Release: none. Never edit BACKLOG.md, merge to <default branch>, ship, release, flip a live
switch or take an outward-facing action. Send me your sharpened criteria before you spawn
workers, each passing item as "ready to merge: <ID> <PR or branch>" with evidence per
criterion, and findings as proposed backlog items. Never write a skill mention in square
brackets in a message. Set needs-review on yourself when every item of the lane is ready to
merge or blocked.
```

## 7. Review, merge and close

Follow the `sprint` skill's steps 5 and 6, with these additions.

1. **Your own evidence only.** Re-run every checkable criterion yourself before you call the
   `backlog` skill's `done` mode. A worker's report is a claim.
2. **Merge after the checks.** Merge or integrate an item only when the project's tests pass on
   the merged result and every criterion is checked. Then sweep the worktrees per `sprint` step 6; in the lanes shape, remove
   them per item by hand (section 6, point 8).
3. **Release by authority, not by habit.** Cutting the version and tag with the project's release
   process is part of closing the sprint. Anything beyond that, publishing an artefact, notarising, deploying,
   uploading to a store, announcing, runs only when the kickoff granted exactly that action for this
   project and this sprint, and only after the sprint scope and version are settled. A grant does
   not stretch: "release with the notarized zip from `./release.sh`" allows running that script and
   publishing its zip, not a deploy, not a second artefact.

## 8. The sprint review

In the user's language, as the `sprint` skill's sprint review, with this table:

| Item | Status | Worker, model, attempts | Evidence (checked by the lead) | Risk or follow-up |
|---|---|---|---|---|

- **Status** is `done`, `blocked` or `deferred` (still in `Doing`), read live from the backlog.
- **Evidence** is the command and its result, the file, or the screen you saw.
- **Follow-ups** are new backlog items with their IDs, never loose bullets.
- In the lanes shape, group the rows by lane, with hotfixes as their own group, and add the
  sprint session per lane and the ship batches (commit, suite result, smoke result).

Then the release line (version, and what was published under which grant, or "tag only"), the
reorganisation lines and worktrees left in place as `sprint` describes, and the questions that
need the project owner's decision, numbered, one per line, plain language, options spelled out,
or "none".

## Do not

- Do not carry a kickoff's grant, command or policy into another project or sprint.
- Do not choose the strongest model because an item matters; choose it because the work needs it.
- Do not jump more than one tier on a retry, or retry a bad brief at a higher tier.
- Do not brief a worker with a fact you did not verify in this project today.
- Do not let two live checks share a resource at once.
- Do not execute the items yourself in plan-only mode.
- Do not publish, deploy or distribute without an explicit grant naming that action.
- Do not let a sprint session edit the backlog, merge, ship or flip a switch; those are yours.
- Do not ship two batches at once, or clean up worktrees in bulk while other lanes or leads live.
- Do not write a skill mention in square brackets in any message to another session.

---

Designed by CoachSteff (Steff Vanhaverbeke). CC BY-SA 4.0: credit Steff Vanhaverbeke (CoachSteff)
and share adaptations under the same licence. Source: https://github.com/CoachSteff/backlog-sprint-skills
