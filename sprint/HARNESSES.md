# Harnesses: running the sprint skills outside Craft Agents

The `backlog`, `sprint`, `sprint-lead` and `sprint-orchestrator` skills are written against Craft
Agents' session tools. This file says what each of those tools becomes in another harness, so the
same skills run in Claude Code, Codex, Antigravity, Mistral Vibe and Gemini CLI. Read it at step 0
whenever `spawn_session` is not in your tool list. `<skills>` below is the folder you installed these
skills in (for example `~/.agents/skills`).

`backlog` needs nothing from this file: it is plain files and git and runs anywhere.

## 1. Pick the mode

| Mode | When | Workers are |
|---|---|---|
| **Full** | Craft Agents (`spawn_session` exists) | sessions, per the `sprint` skill |
| **CLI** | any harness with a shell, and the default for code items outside Craft Agents | headless agent CLI processes started with `cli-worker.sh`, one per item, each in its own worktree |
| **Light** | a non-code item, and the harness has an in-process subagent tool that takes a model | the harness's subagents (table in section 4) |
| **Plan only** | no shell and no subagent tool (ChatGPT, a web chat) | none: post the plan and stop |

Why CLI mode is the default outside Craft Agents: a CLI worker is a real process with its own
worktree, its own log and its own final message, so it can be reviewed like a session; it can be
any harness and any model, whichever harness the lead runs in (a Codex lead can start Claude Code
workers and the other way round); and it nests, so a lead can start sprint sessions that start
workers, which makes lanes possible. In-process subagents in most harnesses get no worktree of
their own and cannot nest, so they are for lookups and small non-code items.

## 2. Craft Agents tool to harness equivalent

| Craft Agents | CLI mode | Light mode |
|---|---|---|
| `get_session_info()` (id, mode) | your id: `<harness>-<YYYYMMDD-HHMM>` you choose at step 0; mode: you are in Execute if shell commands run without a prompt | same |
| `list_sessions` survey (sprint step 2) | `cli-worker.sh status` on every run dir under `~/.sprints/<project>/`, plus `git worktree list` and the `Sprint:` lines in `BACKLOG.md` | `Sprint:` lines and `git worktree list` |
| `spawn_session` | `cli-worker.sh start <harness> <worktree> <brief> <run dir> [model]` | the subagent tool, with the brief as its prompt |
| model choice, `help: true` | the harness's model list (section 3) | the subagent tool's model parameter |
| labels, statuses | none. The backlog `Sprint:` line is the only link, so write it the moment you start a worker | none |
| `set_session_status("needs-review")` by the worker | the worker ends its turn with its hand-back note; the process exits and `<name>.last` holds the note | the subagent returns its note |
| hand-back automation and watchdog | `cli-worker.sh wait <run dir>`: one blocking call that returns as soon as any unreviewed worker ended or died | the harness notifies you when a subagent returns |
| `send_agent_message` (send back) | `cli-worker.sh start` again in the same worktree with the brief plus `Attempt <n>: <the failing criterion>`. Commits from attempt 1 are on the branch | a new subagent call with the same addition |
| a timed wake-up (`schedule-once` or similar) | the harness's own scheduler (section 3), or ask the user to start the next session | same |
| `set_session_status` on yourself | none; your review message is the end of the sprint | none |

## 3. Per harness

| | Claude Code | Codex | Antigravity (`agy`) | Mistral Vibe | Gemini CLI |
|---|---|---|---|---|---|
| You start a skill with | `/sprint-lead` | `$sprint-lead` | `/sprint-lead` | `/sprint-lead` | asks for it; the model activates it |
| Skills folder it reads | `~/.claude/skills` | `~/.agents/skills` or `~/.codex/skills` | `~/.agents/skills` or `~/.gemini/config/skills` | `~/.agents/skills` or `~/.vibe/skills`, via pointers (below) | `~/.agents/skills` or `~/.gemini/skills` |
| Worker in CLI mode | `cli-worker.sh start claude …` | `… start codex …` | `… start agy …` | `… start vibe …` | `… start gemini …` |
| List models | the `--model` aliases `haiku`, `sonnet`, `opus` | `codex exec -m <id>`; ids from `~/.codex/config.toml` | `agy models` | `--model <alias>`, aliases in `~/.vibe/config.toml` | `gemini --list-models` |
| In-process subagents | `Agent` tool, `model`, `isolation: "worktree"`, nests 3 deep | built-in `worker`, model per agent file in `~/.codex/agents/`; worktrees unverified | `invoke_subagent`, workspace `branch` is a worktree, nests | generic subagent, no MCP tools; worktrees unverified | cannot nest; worktrees unverified |
| Own scheduler | `/loop`, scheduled tasks | Codex app Automations | `/schedule`, App Automations | none | none |
| Instruction file | `~/.claude/CLAUDE.md` | `~/.codex/AGENTS.md` | `~/.gemini/GEMINI.md` | `~/.vibe/AGENTS.md` | `~/.gemini/GEMINI.md` |

Tested on 21 Dec 2026 through `cli-worker.sh` in throwaway worktrees, each worker asked to commit a
file and hand back per criterion: **Codex 0.174.0, Antigravity 1.6.0 and Gemini CLI 0.73.0 passed,
two at a time in parallel, and so did Claude Code 2.1.332 and Mistral Vibe 3.2.7.** Each CLI needs
its own sign-in once: `claude auth login`, and for the Vibe CLI (`uv tool install --python 3.14
mistral-vibe`) `vibe --setup` or a Mistral API key; the Vibe app's sign-in does not carry over.

Known traps, each seen in that test:

- **Codex's `workspace-write` sandbox blocks `git commit` in a worktree**, even with the main
  repo's `.git` added: the approval request fails headless. The launcher uses
  `--dangerously-bypass-approvals-and-sandbox`, which is Execute mode.
- **`agy -p` takes the prompt as its own value**: put every other flag before it.
- **Gemini CLI refuses paths outside the working directory**: add every folder your instructions
  point to with `--include-directories`. Gemini CLI is legacy since Antigravity replaced it in June
  2026; prefer `agy`.
- **Vibe rejects a skill whose `name:` is not the kebab-case slug** (`^[a-z0-9]+(-[a-z0-9]+)*$`,
  at most 64 characters), and these skills carry display names such as `"Sprint Lead"`, which
  Craft Agents shows in its skill list. Run `bash <skills>/sprint/vibe-pointers.sh <skills>` once
  after installing or updating: it writes a small pointer per skill into `~/.vibe/skills/<slug>/`
  with the slug as name, the real description and an instruction to read the real SKILL.md. A
  symlink cannot do this, because Vibe would read the same name through it.
- **`claude -p` and `agy -p` print nothing until they finish**, so a quiet log is not a stall. The
  `wait` limit (default 240 minutes) is what catches a hung worker.

## 4. The CLI-mode loop

1. **Run dir**: `~/.sprints/<project>/<your id>/`. It is machine-local and outside every
   repo, so nothing in it is committed.
2. **Per item**: the worktree as in the `sprint` skill (`git worktree add ../<repo>-<id> -b <id>`),
   then the brief written to `<run dir>/<ID>.brief.md`: the `sprint` brief, with its `Hand back:`
   paragraph replaced by
   ```
   Hand back: end your turn with a short note: what you produced, the branch and commit, and
   pass or fail with evidence per Done-when line. If you are blocked on a decision or missing
   input, say BLOCKED on the first line and what you need. You run headless: nobody can answer
   a question during your turn, so never stop to ask.
   ```
   Name every skill in a brief by its file path (`read <skills>/backlog/SKILL.md`): that
   works in every harness, while slash, dollar and bracket forms each work in only one.
3. **Start** with `bash <skills>/sprint/cli-worker.sh start <harness> <worktree>
   <run dir>/<ID>.brief.md <run dir> [model]`, at most four at a time on a laptop. Record it:
   `- Sprint: <your id> · worker: <harness>:<model or default> pid <pid> · attempt: 1`.
4. **Wait** with `cli-worker.sh wait <run dir>`. In Claude Code run it as a background command,
   which notifies you when it returns; elsewhere run it in the foreground. One call, not a loop.
5. **Review** what it reports: read `<run dir>/<worktree name>.last`, then re-run every criterion
   yourself, as `sprint` step 5 says. `BLOCKED` on the first line is a blocked worker. Exit code
   not 0, or `died`, is a failed attempt; read the `.log`. Then `cli-worker.sh seen <run dir>
   <worktree name>` and wait again for the rest.
6. **Close** as in `sprint` step 6. Run dirs stay until the worktree sweep; delete neither by hand.

## 5. Lanes and sprint orchestrators outside Craft Agents

A sprint session or a lead is just another CLI process: write its brief or kickoff to a file and
start it with `cli-worker.sh start` in the project's working directory (not a worktree). It runs
the sprint skill in CLI mode itself and starts its own workers. It cannot message you while it
runs, so it reports by ending its turn: `ready to merge:` lines, proposed items and questions are
its final message, and you read them from its `.last`. A sprint orchestrator gives each lead its own run
dir and waits on them the same way. Keep the tree shallow outside Craft Agents: sprint orchestrator, lead,
worker, and lanes only when a lead has more than six items.

---

Designed by CoachSteff (Steff Vanhaverbeke). CC BY-SA 4.0: credit Steff Vanhaverbeke (CoachSteff)
and share adaptations under the same licence. Source: https://github.com/CoachSteff/backlog-sprint-skills
