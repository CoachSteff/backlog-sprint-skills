#!/usr/bin/env bash
# Let Mistral Vibe load these skills. Vibe skips any skill whose `name:` is not its kebab-case
# folder name, and these skills carry display names ("Sprint Lead") for Craft Agents. This writes
# a pointer per skill into ~/.vibe/skills/<slug>/SKILL.md: the slug as name, the real description,
# and one instruction to read the real SKILL.md. Run it again after every update; it is idempotent
# and removes pointers whose skill is gone.
#
#   vibe-pointers.sh <skills-dir> [slug ...]     default slugs: backlog sprint sprint-lead sprint-orchestrator
set -eu
src=$(cd "${1:?skills dir, for example ~/.agents/skills}" && pwd); shift
[ $# -gt 0 ] && slugs="$*" || slugs="backlog sprint sprint-lead sprint-orchestrator"
SRC="$src" LIST="$slugs" OUT="${VIBE_HOME:-$HOME/.vibe}/skills" python3 - <<'PY'
import os, re, json, pathlib
src, out = pathlib.Path(os.environ["SRC"]), pathlib.Path(os.environ["OUT"])
slugs, mark = os.environ["LIST"].split(), "generated-by: vibe-pointers.sh"
def front(text):
    m = re.match(r"---\n(.*?)\n---", text, re.S); f = {}
    for line in (m.group(1).splitlines() if m else []):
        k, _, v = line.partition(":"); v = v.strip()
        if v.startswith('"') and v.endswith('"'):
            try: v = json.loads(v)
            except ValueError: v = v[1:-1]
        f.setdefault(k.strip(), v)
    return f
for slug in slugs:
    real = src / slug / "SKILL.md"
    if not real.is_file(): print(f"skip {slug}: no {real}"); continue
    f = front(real.read_text())
    if f.get("name") == slug: print(f"ok   {slug}: Vibe loads it as it is"); continue
    desc = re.sub(r"\s+", " ", f.get("description", slug)).strip()[:1024]
    want = (f"---\nname: {slug}\ndescription: {json.dumps(desc, ensure_ascii=False)}\nmetadata:\n  {mark}\n---\n\n"
            f"This is a pointer for Mistral Vibe. The skill itself is {real}.\n"
            f"Read that file in full now and follow it as this skill; paths in it are relative to {real.parent}.\n")
    t = out / slug / "SKILL.md"
    have = t.read_text() if t.is_file() else None
    if have == want: print(f"ok   {t}")
    elif have is not None and mark not in have: print(f"skip {t}: a real skill, left alone")
    else: t.parent.mkdir(parents=True, exist_ok=True); t.write_text(want); print(f"wrote {t}")
if out.is_dir():
    for d in sorted(out.iterdir()):
        t = d / "SKILL.md"
        if d.name not in slugs and t.is_file() and mark in t.read_text() and str(src) in t.read_text():
            t.unlink()
            if not any(d.iterdir()): d.rmdir()
            print(f"removed {d}")
PY
