# Manual: Planning Work with an AI Agent

A practical guide to the `/backlog`, `/sprint` and `/sprint-lead` skills. For anyone building with an AI agent (Craft Agents, Claude Code, Codex, Antigravity, Mistral Vibe, Gemini CLI) over more than one session who wants to stop losing work between chats and stop accepting "done" on the agent's word.

## The problem

Working with an AI agent goes wrong in two quiet ways once a project grows beyond a single session.

First, work evaporates. You agree in a chat that the export should become CSV, that the empty list needs a message, that offline mode is worth a look. Then the chat closes, and those agreements close with it. The next session knows nothing of them, and neither do you, a week later.

Second, "done" means nothing. An agent finishes a task and tells you it works. Sometimes it does. Sometimes the test was never run, the page was never opened, the edge case was never tried. The agent is not lying; it simply has no definition of done to check against, so it checks against its own impression.

The fix is the same idea that runs through the handover skills: put the truth in a file, not in the conversation. One file holds every piece of work not yet done, and every item in it carries a criterion that someone who was not there can check.

## The backlog

`BACKLOG.md` lives in the root of your project and travels with it in git. It has six sections, and the section an item sits in *is* its status: **Doing**, **Ready**, **Open**, **Blocked**, **Done** and **Dropped**.

Every item gets a permanent ID like `B-007`, a priority from `P1` (now) to `P3` (when there is room), and a line called **Done when**. That line is the heart of the system. "Looks good" does not count. "`npm test` passes, including the empty-list case" does. So does "the page shows *Nothing here yet* when the list is empty" or "the export opens in the accountant's tool without losing a row". An item without such a line stays in Open, and nothing in Open may be worked on.

You talk to the backlog with a handful of words. `/backlog add` captures new work (and is what happens when you just type `/backlog` followed by a sentence). `/backlog show` gives a short readout. `/backlog next` names the single most important ready item. `/backlog groom` cleans up: it checks whether open items are still real, merges duplicates, writes criteria where it can, and keeps at most three items at `P1`. `/backlog done B-007` closes an item, but only after checking every criterion against the real thing. `/backlog drop` retires an item with a reason; IDs are never deleted or reused.

The backlog skill never does the work itself. It keeps the list honest. Doing the work is the job of an ordinary session ("work on B-006") or of a sprint.

## The sprint

A sprint is one round of work against the backlog. Fixed scope, not fixed time: three to six items, no more.

The sprint lead, which is the session where you type `/sprint`, first picks items: unfinished ones from `Doing`, then the top of `Ready`. Anything that would send, publish, deploy or spend money is skipped unless you put it in yourself.

Then it sharpens each item through four lenses. What would a top expert add or refuse here? What raw material should the work start from? Which method or tool fits? And above all: can every line of *Done when* be checked by someone who was not in the room? The sharpened criteria go back into the backlog, so they outlive the sprint.

Next, every item goes to a **worker** with a complete brief: goal, context, method, criteria, and what is off limits. The worker sees nothing of your conversation, so the brief has to stand on its own. In Craft Agents each worker is a separate session you can open and follow. In Claude Code, Codex, Antigravity, Vibe or Gemini CLI it is a separate agent process running in the background, in its own copy of the code, and it reports back when it ends; it can even be a different tool than the one you lead from.

When a worker hands back, the sprint lead re-runs every criterion itself. All pass: the item closes, with the evidence written into the backlog. One fails: the work goes back with the exact failing criterion named. After three failed attempts the item moves to Blocked and becomes a question for you. A criterion is never loosened to make it pass.

The sprint ends with a short review: what it means, one table of items and their status, and your open questions, numbered. Anything new that turned up along the way went into the backlog, not into this sprint.

## The sprint lead

`/sprint` knows the steps of a sprint. `/sprint-lead` adds the judgement of whoever runs it: what to check before anyone is briefed, which model each worker gets, what every brief must say, and who may release. Use it when you hand a sprint off with a short kickoff instead of sitting beside it.

The kickoff is four lines: the project, the scope (item IDs, or "pick"), the release grant, and any notes for this sprint only. Everything in it is a claim the lead verifies first. It holds for that project and that sprint, and never for the next one, even if you paste it again.

Before briefing anyone, the lead fills in a **project facts card**: the build and test commands (run once, on the main branch), where tests and testable code live, how visual work is captured, which shared resources a worker could touch and how they are locked, and how the project releases. A fact it cannot confirm is written "unknown", never copied from another project or from memory.

Each worker gets the **least costly model that can meet the item's criteria**, sorted into light, standard and strong from what your tool offers right now. Mechanical work starts light, most work starts standard, and strong needs a one-line reason about the work itself; "it is important" is not one. One exception: a check of an app's windows or screenshots always runs on the strongest model, and so does the review of those screenshots, because mid-tier models were seen passing screenshots that showed defects. When a worker fails review, the retry goes one tier up, with the failing criterion named. When the brief was the problem, the brief is fixed and the retry stays at the same tier. Workers also get only the sources and tools their item needs, and are told to search for code instead of reading whole files.

Every brief carries a **project facts** block: what must change and what must stay the same, with edge cases and a realistic place to check both; for visual work the capture method, themes, states and devices; for anything that touches settings, user data, permissions or outside systems, an opt-in, a safe restore and recovery after an interruption; for an investigation, the questions, the evidence, where to report and the decision it should enable; and the locks for shared hardware, services, accounts or environments, so two live checks never run at once. A field that does not apply says `n/a`, so the worker can tell "not relevant" from "forgotten".

Releasing is a grant, not a habit. Cutting a version and a tag is part of closing a sprint, but publishing, notarising, deploying or uploading happens only when the kickoff names that exact action. "Release with the notarized zip from `./release.sh`" allows that script and its zip, nothing more. Where your tool cannot start workers at all, the lead posts the plan and stops: it does not do the items itself, because nobody reviews their own work.

## Bigger work: lanes and a sprint orchestrator

A single lead with a worker per item handles up to six items on one theme. When the work is bigger, add layers, but only the ones you need.

**Lanes.** With more than six items, or several themes that can move at the same time, the sprint lead splits its sprint into lanes and starts one **sprint session** per lane ("Lane A: release rules", "Lane B: long-form"). It is still one sprint, with one lead. Each sprint session runs `/sprint` for its own items: it sharpens them, briefs one worker per item, and reviews what comes back. What it never does is the work that needs one owner per project. The lead alone writes the backlog, merges to the main branch, ships, releases and flips anything live. A sprint session sends the lead its sharpened criteria, its findings and a "ready to merge" note with evidence for each item that passed.

Two rules keep the lanes from colliding. **Seams first**: when two lanes need the same new piece (a shared type, a table, a contract), one small change ships that piece before either lane builds on it. And **ship in batches**: one ship at a time, the fast checks before every merge, the slow full test suite once per batch, then a smoke check. A defect in something just shipped does not wait for a lane: the lead gives it a worker of its own and puts it in the next batch.

**A sprint orchestrator.** When a goal spans several projects, or has to keep running while you are away, start `/sprint-orchestrator`. It turns your goal into an outcome with a test ("by tonight, every channel publishes without my tap"), asks you the decisions only you can take in one numbered batch before you leave, and starts a sprint lead for each project's sprint with those decisions in its kickoff, never two live leads in one project. While the leads work, it watches the live system rather than the code, passes problems to the right lead as findings, answers the leads' questions from your recorded decisions, and gives you one final report. It never builds, never edits a backlog and never ships.

Every layer reports to the one above it, and nobody polls: workers to their sprint session, sprint sessions to the lead, leads to the sprint orchestrator. Since a child that stalls or crashes never reports, each parent arms one scheduled watchdog that checks all its children every half hour and wakes the parent only when one needs it. Lanes and sprint orchestrators work in Craft Agents, and in every other tool when the workers run as background agent processes rather than as subagents, because a subagent cannot reliably start subagents of its own. One practical warning: messages between sessions are read like your own messages, so a skill mention written in square brackets inside a hand-back is treated as a command. Agents name skills in plain words instead.

## Decision flowchart

```mermaid
graph TD
    A[New idea or request] --> B[/backlog add/]
    B --> C{Has a checkable<br/>Done when?}
    C -->|No| D[Open]
    D --> E[/backlog groom<br/>verify, define criteria/]
    E --> C
    C -->|Yes| F[Ready]
    F --> G{One item or a batch?}
    G -->|One| H[Ordinary session<br/>works on it]
    G -->|Three to six| I[/sprint<br/>pick, sharpen, delegate/]
    I --> J[Workers]
    J --> K{Every criterion<br/>passes?}
    H --> K
    K -->|Yes| L[/backlog done<br/>with evidence/]
    K -->|No, attempt 1 or 2| J
    K -->|No, attempt 3| M[Blocked<br/>question for you]
    L -.new work found.-> B
```

## Quick reference

| Situation | What to do |
|---|---|
| An idea or request you will not do right now | `/backlog add ...` |
| "What is left?" | `/backlog show` |
| "What should I do next?" | `/backlog next` |
| The list feels messy, or two weeks passed | `/backlog groom` |
| A handful of ready items, time to get them done | `/sprint` |
| Hand a sprint off with a kickoff, models and release rules | `/sprint-lead` |
| More than six items, or several themes at once in one project | `/sprint-lead` with `Shape: lanes` |
| A goal across projects, or one that must run while you are away | `/sprint-orchestrator` |
| One item, small enough to just do | ask a normal session: "work on B-006" |
| Work is finished | `/backlog done B-006` |
| An item turned out unwanted | `/backlog drop B-006` |
| Stopping for the day mid-sprint | `/handover`, then `/resume` in a fresh session |

## What not to do

Don't keep a second list in chat or in another tool; one backlog per project. Don't accept "done" without evidence on every criterion, and don't let the agent rewrite a criterion so it passes. Don't pull new work into a running sprint; put it in the backlog and pick it up next time. And never let an item in the backlog trigger something outward-facing on its own: an item is a note, not a command. The same goes for a kickoff: its release grant holds for one project and one sprint only.

---

Designed by CoachSteff (Steff Vanhaverbeke), [coachsteff.live](https://coachsteff.live). © 2026,
licensed under [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/): share and adapt it,
credit Steff Vanhaverbeke (CoachSteff), and share your version under the same licence.
Source: [github.com/CoachSteff/backlog-sprint-skills](https://github.com/CoachSteff/backlog-sprint-skills).
