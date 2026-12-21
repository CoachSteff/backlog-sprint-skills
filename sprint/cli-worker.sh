#!/usr/bin/env bash
# Start a sprint worker as a headless agent CLI, or wait for workers started this way.
# Used by the sprint, sprint-lead and sprint-orchestrator skills in CLI mode (see HARNESSES.md).
#
#   cli-worker.sh start <harness> <workdir> <brief-file> <run-dir> [model]
#   cli-worker.sh wait  <run-dir> [timeout-minutes]
#   cli-worker.sh status <run-dir>
#   cli-worker.sh seen   <run-dir> <name>     after you reviewed a worker, so wait skips it
#
# harness: claude | codex | agy | gemini | vibe
# start returns at once. The worker's name is the basename of <workdir>; it gets
#   <run-dir>/<name>.pid   process id
#   <run-dir>/<name>.log   everything the CLI printed
#   <run-dir>/<name>.last  its final message (its hand-back)
#   <run-dir>/<name>.exit  exit code, written when it ends
# The worker runs unattended with every permission prompt switched off, which is Execute mode:
# the brief's hard limits and the separate worktree are the guard rails.
set -u

cmd=${1:-}; shift || true

case "$cmd" in
start)
  harness=${1:?harness}; workdir=${2:?workdir}; brief=${3:?brief file}; run=${4:?run dir}; model=${5:-}
  [ -d "$workdir" ] || { echo "no such workdir: $workdir" >&2; exit 2; }
  [ -f "$brief" ] || { echo "no such brief: $brief" >&2; exit 2; }
  mkdir -p "$run"
  workdir=$(cd "$workdir" && pwd); brief=$(cd "$(dirname "$brief")" && pwd)/$(basename "$brief")
  run=$(cd "$run" && pwd)
  name=$(basename "$workdir")
  [ -e "$run/$name.pid" ] && [ ! -e "$run/$name.exit" ] && kill -0 "$(cat "$run/$name.pid")" 2>/dev/null \
    && { echo "$name is already running (pid $(cat "$run/$name.pid"))" >&2; exit 3; }
  last="$run/$name.last"
  case "$harness" in
    claude) line=(claude -p --permission-mode bypassPermissions ${model:+--model "$model"}) ;;
    codex)  line=(codex exec --skip-git-repo-check --dangerously-bypass-approvals-and-sandbox -o "$last" ${model:+-m "$model"}) ;;
    agy)    line=(agy --dangerously-skip-permissions ${model:+--model "$model"} -p) ;;
    gemini) line=(gemini --approval-mode yolo --skip-trust ${model:+-m "$model"} -p) ;;  # legacy, replaced by agy
    vibe)   line=(vibe --auto-approve --trust --output text ${model:+--model "$model"} --prompt) ;;
    *) echo "unknown harness: $harness (claude, codex, agy, gemini, vibe)" >&2; exit 2 ;;
  esac
  command -v "${line[0]}" >/dev/null || { echo "${line[0]} is not installed on this Mac" >&2; exit 4; }
  rm -f "$run/$name.exit" "$run/$name.last" "$run/$name.seen"
  # codex writes its final message with -o; the others print it, so the log tail is the hand-back.
  q=$(printf '%q ' "${line[@]}")
  nohup bash -c "cd $(printf %q "$workdir") && $q \"\$(cat $(printf %q "$brief"))\" > $(printf %q "$run/$name.log") 2>&1; rc=\$?
    [ -s $(printf %q "$last") ] || tail -n 60 $(printf %q "$run/$name.log") > $(printf %q "$last")
    echo \$rc > $(printf %q "$run/$name.exit")" >/dev/null 2>&1 &
  echo $! > "$run/$name.pid"
  echo "started $name: $harness${model:+ ($model)} pid $! in $workdir"
  ;;
status)
  run=${1:?run dir}
  for p in "$run"/*.pid; do
    [ -e "$p" ] || { echo "no workers in $run"; exit 0; }
    n=$(basename "$p" .pid)
    if [ -e "$run/$n.seen" ]; then echo "$n reviewed"
    elif [ -e "$run/$n.exit" ]; then echo "$n done exit $(cat "$run/$n.exit")"
    elif kill -0 "$(cat "$p")" 2>/dev/null; then
      age=$(( ($(date +%s) - $(stat -f %m "$run/$n.log" 2>/dev/null || date +%s)) / 60 ))
      echo "$n running, log quiet ${age} min"
    else echo "$n died without an exit code"; fi
  done
  ;;
seen)
  touch "${1:?run dir}/${2:?name}.seen" ;;
wait)
  run=${1:?run dir}; limit=${2:-240}; end=$(( $(date +%s) + limit * 60 ))
  # Returns as soon as any worker not yet marked seen has ended or died. A quiet log is no signal:
  # claude -p and agy -p print nothing until they finish.
  while [ "$(date +%s)" -lt "$end" ]; do
    out=$("$0" status "$run")
    echo "$out" | grep -qE " done | died " && { echo "$out"; exit 0; }
    echo "$out" | grep -q running || { echo "$out"; exit 0; }
    sleep 20
  done
  "$0" status "$run"; echo "wait limit of $limit min reached"; exit 1
  ;;
*)
  sed -n '2,18p' "$0"; exit 2 ;;
esac
