# Patterns: backlog-driven development with AI agents

These are the working patterns behind the Backlog and Sprint skills. They come from a few weeks
of building a real web app this way: hundreds of commits, nineteen releases, and sprints that
shipped several releases in a single day. They have since been reused in other projects.

The patterns don't depend on any particular tool. Hand this file to any coding agent (Claude
Code, Codex, Gemini, Cursor, Craft Agents) as its working agreement. The skills in this repo
automate them; the patterns hold without them.

**What actually changed:** a person used to brief an agent in a chat and judge its work by its own
report. Now the brief lives in a file, and an item is done when a check anyone can run says so.
Everything below follows from those two changes.

Patterns marked *(adopting)* are agreed but not yet built into the skills; the backlog item
says where.

---

## The roles

| Role | Who | Owns |
|---|---|---|
| Product owner | the person who owns the project | what matters, what goes out, every decision only a person can take |
| Sprint orchestrator | one agent session per goal, only when the goal is big | the goal, the owner's decisions, which leads run, the live system's health, the final report |
| Lead | one agent session per sprint, one live per project | picking items, writing briefs, the backlog, merging, shipping, closing items |
| Sprint session | one agent session per lane, only when a lead splits its sprint into lanes | sharpening its lane's items, briefing and reviewing their workers |
| Worker | one agent session per item | building one item in isolation, then reporting back |
| Helper | a subagent inside any session | a quick lookup or parallel read; never a deliverable |
| Backlog | `BACKLOG.md` | the only list of what is not done yet |

A lead plans and checks; it builds only what is too small for a worker. A worker never hands its
item on to another agent. Most work needs only the owner, a lead and workers; section E says
when the other layers earn their place.

---

## A. The contract

### A1. The backlog is the contract
One versioned `BACKLOG.md` per project, in the repo. Every item has a permanent ID (`B-001`), a
priority (`P1` to `P3`), and a section that is its status: Doing, Ready, Open, Blocked, Done,
Dropped. Work that is not an item does not exist once the chat closes. IDs are never reused, so
commits, branches, sessions and notes can all cite them.

*Brief it as:* "Work only on backlog items. Cite the ID in branch names and commit messages.
New work you find goes into the backlog, not into your current task."

### A2. Ready means checkable
An item can be worked on only when its `Done when` can be checked by someone who wasn't there:
a command that passes, a measurement, a screenshot at a stated size, a count that matches a
source. "Looks good" is not a criterion. Name the devices, languages and viewports explicitly
(for example: iPad Safari, NL/EN/FR, 1440×900). An item without such a criterion stays in Open.

### A3. Sharpen through four lenses
Before an item goes to a worker, its criteria pass four questions. Each one must change the
item, or it was asked for show:
1. What would a top practitioner add or refuse?
2. What is the primary material (the raw data, the real device, the spec), and where is it?
3. Which method, tool or skill does the job?
4. Which external check proves it?

### A4. Docs are part of done
Documentation is written alongside the feature, not afterwards. An item that changes what a user
sees or does names the guide page or section it updates, or links a docs item that ships in the
same release. In practice: every release ships with its guide update. *(adopting:
backlog-sprint-skills B-002)*

### A5. Fixed scope; findings feed the backlog
A sprint takes three to six items and doesn't grow. What a worker discovers becomes a new item
(one phone check turned up four new items). That keeps sprints short and nothing gets lost.

---

## B. Delegation

### B1. Self-contained briefs
The worker sees nothing of the conversation that produced the item. The brief carries
everything: goal, context with paths and IDs, primary material, method, numbered criteria,
what is out of scope, hard limits, and how to report back. No "as discussed".

```
You are a worker for <lead>, project <slug>, item <ID>. Do not hand this item on to another agent.
Goal:              <one outcome>
Context:           <paths, ids, decisions already made>
Primary material:  <what to read or run first>
Method:            <technique, skill, tool>
Ports:             dev <n>, browser debugging <m>
Docs:              <guide section to update, or "none: no user-visible change">
Done when (report each line):
  1. ...
Out of scope:      <what not to touch>
Hard limits:       nothing outward-facing (push, deploy, publish, send, spend) unless
                   allowed here; never delete; do not edit BACKLOG.md.
Report back:       what you made, where it lives, pass/fail per criterion with the
                   command that proves it; then signal "ready for review" or "blocked".
```

### B2. One item, one worktree, one branch
Each worker gets its own git worktree (`../<repo>-<id>`, branch `<id>`). Parallel workers never
touch the same checkout, so five can build at once.

### B3. Lease shared resources
Anything two workers could collide on gets handed out per worker: dev server port, browser
debugging port, simulator, test database. In the project these patterns
come from, parallel workers broke each other's browser sessions until each got its own port. *(adopting: B-004)*

### B4. Autonomy inside, a human gate at the edge
Workers run without permission prompts, because a worker waiting on a click stalls the whole
sprint. The guard rails are the worktree and the brief's hard limits. Everything outward-facing
(tagging a release, deploying, publishing, contacting anyone) is a separate item that waits for
the product owner, with its order written down (for example: server engine first, then
configuration, then client).

### B5. Workers report back; the lead doesn't watch
A worker signals "ready for review" or "blocked" and the lead responds. The lead doesn't poll
workers. A watchdog covers the one failure signals miss: a worker that stops mid-task but still
looks active (no output for 30 minutes means take over from its worktree). *(adopting: B-005)*

---

## C. Verification

### C1. The builder doesn't approve its own work
A worker's "done" is a claim. The lead re-runs every criterion before closing the item and never
rewords a criterion so it passes. Evidence goes on the Done line: what was run, what it showed,
which commit.

### C2. Three attempts, then a person
A failed review sends the item back with the exact criterion that failed. After the third failed
attempt the item goes to Blocked with a plain question for the product owner. No endless loops.

### C3. Test on the real thing
Emulators lie about touch, keyboards and Safari. Check on the real browser and the real
simulator, and write the gotchas down. An item about tablets is measured on a real tablet
browser, not a resized desktop window.

### C4. Checks live in the repo
The script that proves an item is done is committed alongside the code, with one shared
harness, so the proof can be re-run by anyone, on any Mac, later. A proof that sits in an ignored
folder on one laptop isn't evidence. *(adopting: B-006)*

### C5. Conventions enforced by tests
When a rule is easy for an agent to forget, a test makes forgetting fail. For example: a new
action that isn't registered in the app's action list fails a test, and a share link that no
longer fits its QR code fails a test. Rules in prose
get forgotten; rules in tests don't.

### C6. Turn gotchas into guard rails
Every lesson a worker writes down ("this starter must stay last", "add every link field to the
key") is a candidate test. Grooming converts them, so memory notes shrink instead of grow.
*(adopting: B-007)*

### C7. Main is checked on a clean machine
Every push to main runs install, tests, type check and build on GitHub. It warns, it doesn't
block: a red cross and a mail when two branches that passed separately break together.
*(not yet part of the skills)*

---

## D. Memory and state

### D1. State lives in files, not in context
A session can end, compact or crash at any moment. Everything needed to continue is in files:
the backlog (with a `Sprint:` line naming the lead, worker and attempt per item), `PROGRESS.md`,
and a handover note for the next session on the same machine. A fresh agent rebuilds the sprint
from those files.

### D2. Every item leaves a lesson behind
At the end of an item the worker records what tripped it up and how to avoid it, in one short
note in the project's memory. These notes are why the tenth item of a kind goes faster than the
first.

### D3. The backlog is visible where people look
Backlog-only commits are pushed straight away, so any backlog app or anyone on GitHub
sees the real state. *(adopting: B-009)* Code is pushed with releases.

### D4. Groom on a rhythm
At least every 14 days: re-check every Open and Blocked item against the code, merge duplicates,
give criteria or drop, keep at most three P1s. An item that hasn't been checked in 14 days isn't
reliable information.

---

## E. Scaling up

### E1. Add a layer only when the work outgrows one
One lead with workers handles up to six items on one theme. More items, or several themes that
can move independently, get **lanes**: the lead splits its one sprint and runs a sprint session per lane, and each sprint
session runs its own workers. A goal that spans projects, runs for hours, or must keep going while
the owner is away gets a **sprint orchestrator** above the leads. In one real run, a sprint orchestrator, one lead
and five lanes shipped two dozen merged changes in a morning, while the owner was away for the day.

### E2. One owner for every shared thing
Parallel lanes are safe because the things that cannot be shared each have exactly one owner.
The lead is the only one who writes the backlog, the only one who merges to the main branch, the
only one who ships, and the only one who flips a live switch. Sprint sessions send it sharpened
criteria, findings and "ready to merge" notes with evidence; they never do those things themselves.

### E3. Seams first
When two lanes need the same new type, table, contract or interface, one small change lands that
seam first, and both lanes build on it. Agreements between lanes are written into the items they
bind. Two lanes that each invent their own version of a shared shape will collide at merge time.

### E4. Ship in serialised batches
One ship at a time. Each change passes the fast checks before it merges; the slow full suite runs
once per batch, not once per change, followed by a smoke check, and the batch's commit is written
into each item. Merges that arrive while a ship runs go into the next batch.

### E5. Each layer reports to the one above it
Workers hand back to their sprint session, sprint sessions to the lead, leads to the sprint orchestrator,
the sprint orchestrator to the owner. Questions travel up the same way, and only what nobody below can
answer reaches the owner, in one numbered batch. Nobody polls: a status change or a message wakes
the parent, and every return starts with a live check of the children. Because a child that
stalls or crashes never rings, each parent also arms one scheduled watchdog over all its children:
a one-off check that messages the parent as soon as a child needs it, and otherwise reschedules
itself quietly. One per parent, never one per child.

### E6. The sprint orchestrator watches the real thing
While the leads change code, the sprint orchestrator checks that the system they change still works in
real life: is something planned for today, did the last ship stay healthy, is the machine
overloaded. A problem becomes a finding for the lead, who files it as an item. The sprint orchestrator
never fixes code itself.

### E7. Mind the machine and the messages
Every live agent session costs memory and processes; a big tree can starve the machine, so check
the load before each wave and clean up finished sessions. And every message between sessions is
read like a user's message: a tool that treats a certain syntax as a command (such as a skill
mention) will act on it even inside a quoted hand-back. Name things in plain words.

## F. Measuring it

Four numbers per sprint, all computed from `BACKLOG.md`, so nobody's opinion decides whether the
way of working is improving: *(adopting: B-003)*

| Number | Definition | Healthy direction |
|---|---|---|
| Lead time | median days from Added to Done | down |
| First-pass yield | share of items closed on attempt 1 | up |
| Reopens | Done items that came back | down, near zero |
| Escaped defects | new items whose source is a review of shipped work | down |

---

## Anti-patterns

- Briefing in chat and keeping the real list in your head or the conversation.
- Accepting "done" on the agent's word.
- Two workers in one checkout, or on one port.
- Pulling new work into a running sprint.
- Loosening a criterion until it passes.
- A second list in another tool that drifts from `BACKLOG.md`.
- A worker that deploys because an item mentions deploying.

## Adopting this in a new project

1. Create `BACKLOG.md` in the format of the Backlog skill.
2. Add a pointer in the repo's `AGENTS.md`: where the backlog is, the test/build commands, and
   this file.
3. Write `Done when` lines before anything is built.
4. Run the first sprint with two or three items, and only then go parallel.
5. Report the four numbers from the third sprint on.

---

Designed by CoachSteff (Steff Vanhaverbeke), [coachsteff.live](https://coachsteff.live). © 2026,
licensed under [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/): share and adapt it,
credit Steff Vanhaverbeke (CoachSteff), and share your version under the same licence.
Source: [github.com/CoachSteff/backlog-sprint-skills](https://github.com/CoachSteff/backlog-sprint-skills).
