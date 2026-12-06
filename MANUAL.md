# Manual: Planning Work with an AI Agent

A practical guide to the `/backlog` and `/sprint` skills. For anyone building with an AI agent (Claude Code, Craft Agents) over more than one session who wants to stop losing work between chats and stop accepting "done" on the agent's word.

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

Next, every item goes to a **worker** with a complete brief: goal, context, method, criteria, and what is off limits. The worker sees nothing of your conversation, so the brief has to stand on its own. In Craft Agents each worker is a separate session you can open and follow; in Claude Code it is a subagent that reports back.

When a worker hands back, the sprint lead re-runs every criterion itself. All pass: the item closes, with the evidence written into the backlog. One fails: the work goes back with the exact failing criterion named. After three failed attempts the item moves to Blocked and becomes a question for you. A criterion is never loosened to make it pass.

The sprint ends with a short review: what it means, one table of items and their status, and your open questions, numbered. Anything new that turned up along the way went into the backlog, not into this sprint.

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
| One item, small enough to just do | ask a normal session: "work on B-006" |
| Work is finished | `/backlog done B-006` |
| An item turned out unwanted | `/backlog drop B-006` |
| Stopping for the day mid-sprint | `/handover`, then `/resume` in a fresh session |

## What not to do

Don't keep a second list in chat or in another tool; one backlog per project. Don't accept "done" without evidence on every criterion, and don't let the agent rewrite a criterion so it passes. Don't pull new work into a running sprint; put it in the backlog and pick it up next time. And never let an item in the backlog trigger something outward-facing on its own: an item is a note, not a command.

---

Designed by CoachSteff (Steff Vanhaverbeke), [coachsteff.live](https://coachsteff.live). © 2026,
licensed under [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/): share and adapt it,
credit Steff Vanhaverbeke (CoachSteff), and share your version under the same licence.
Source: [github.com/CoachSteff/backlog-sprint-skills](https://github.com/CoachSteff/backlog-sprint-skills).
