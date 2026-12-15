#!/bin/sh
# deploy.sh — deploy the session kit from this repo to a project root.
# Usage: deploy.sh <project-root>
#
# Deploys into <project-root>/sessions/ (created if absent):
#   init.md + planner.md + executor.md + auditor.md + designer.md +
#   empty state.md / todo.md / log.md scaffolds (only if absent — never
#   overwritten).
# - Role files deploy verbatim; drifted copies are overwritten (they are
#   generated extracts, never hand-edited — edit the master, redeploy).
# - init.md is MERGED: Root line filled with the PROJECT ROOT (not the
#   sessions/ subdir), existing PROJECT NOTES section preserved.
# - MIGRATION: files carrying the old "session-" prefix from kit versions
#   before 0.0.12 are renamed to their new unprefixed names first, so
#   existing state/todo/log content is kept, not duplicated. Old kit
#   extracts are then overwritten by redeploy in the usual way.
# Reports (does not create) missing AGENTS.md at the project root — that
# belongs to the project's PLANNER conversion, not this script.

set -eu

SRC=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
[ $# -eq 1 ] || { echo "usage: deploy.sh <project-root>" >&2; exit 1; }

ROOT=$1
[ -d "$ROOT" ] || { echo "error: not a directory: $ROOT" >&2; exit 1; }
ROOT=$(CDPATH= cd -- "$ROOT" && pwd)
TARGET="$ROOT/sessions"
mkdir -p "$TARGET"

INIT=init.md
KIT="$INIT planner.md executor.md auditor.md designer.md"
STATE_FILES="state.md todo.md log.md"
SCAFFOLD_STATE='# CURRENT STATE ONLY. Rewritten, never appended.
'
SCAFFOLD_TODO='# WORK QUEUE. Pending first; completed marked [x].
'
SCAFFOLD_LOG='# APPEND-ONLY OUTCOMES LEDGER. date, task name, outcome, files touched.
'

for f in $KIT; do
  [ -f "$SRC/$f" ] || { echo "error: master missing: $SRC/$f" >&2; exit 1; }
done

# Migration: rename old session-prefixed kit files to unprefixed names.
# Role extracts and protocol copies get clobbered on redeploy anyway, so
# only state/todo/log content matters — renamed, never overwritten.
MIGRATE="session-init.md:init.md session-planner.md:planner.md \
session-executor.md:executor.md session-auditor.md:auditor.md \
session-state.md:state.md session-todo.md:todo.md session-log.md:log.md"
for pair in $MIGRATE; do
  old=${pair%%:*}; new=${pair#*:}
  if [ -f "$TARGET/$old" ]; then
    if [ -f "$TARGET/$new" ]; then
      echo "WARNING: both $old and $new exist in $TARGET; keeping $new, leaving $old in place — review manually"
    else
      mv "$TARGET/$old" "$TARGET/$new"
      echo "migrated: $old -> $new"
    fi
  fi
done

# Extract target's existing PROJECT NOTES (between the PROJECT NOTES and
# MASTER headers), trimmed of trailing whitespace.
NOTES_FILE=$(mktemp)
trap 'rm -f "$NOTES_FILE"' EXIT
if [ -f "$TARGET/$INIT" ]; then
  awk '/^PROJECT NOTES/{f=1;next} /^MASTER/{f=0} f' "$TARGET/$INIT" \
    | sed -e 's/[[:space:]]*$//' > "$NOTES_FILE"
fi

# Role files: verbatim, with drift warning.
for f in planner.md executor.md auditor.md designer.md; do
  if [ -f "$TARGET/$f" ] && ! cmp -s "$SRC/$f" "$TARGET/$f"; then
    echo "overwriting drifted copy: $TARGET/$f"
  else
    echo "deploy: $f"
  fi
  cp "$SRC/$f" "$TARGET/$f"
done

# init: fill Root line with the PROJECT ROOT, stamp Kit source with this
# script's own directory, splice PROJECT NOTES back in if any.
TMP=$(mktemp)
sed "s|^  Root: .*|  Root: $ROOT|" "$SRC/$INIT" > "$TMP"
awk -v ks="Kit source: $SRC (stamped by deploy.sh; ask user if stale)" \
  '{print} /^MASTER$/{print ks}' "$TMP" > "$TMP.k" && mv "$TMP.k" "$TMP"
if [ -s "$NOTES_FILE" ]; then
  TMP2=$(mktemp)
  sed "/^PROJECT NOTES/r $NOTES_FILE" "$TMP" > "$TMP2"
  mv "$TMP2" "$TMP"
fi
mv "$TMP" "$TARGET/$INIT"
chmod 644 "$TARGET/$INIT"  # normalize deployed init perms (cosmetic: match sibling kit files)
echo "deploy: $INIT (Root: $ROOT)"

# State files: scaffold only if absent; existing files are never touched.
scaffold() {
  f=$1; body=$2
  if [ -f "$TARGET/$f" ]; then
    echo "keep existing: $f"
  else
    printf '%s' "$body" > "$TARGET/$f"
    echo "scaffold: $f"
  fi
}
scaffold state.md "$SCAFFOLD_STATE"
scaffold todo.md  "$SCAFFOLD_TODO"
scaffold log.md   "$SCAFFOLD_LOG"

# Report only: AGENTS.md is PLANNER conversion work, lives at project root.
[ -f "$ROOT/AGENTS.md" ] || echo "missing: $ROOT/AGENTS.md (created during PLANNER conversion)"

# Warn if AGENTS.md still references old file names.
if [ -f "$ROOT/AGENTS.md" ] && grep -q "sessions/session-" "$ROOT/AGENTS.md" 2>/dev/null; then
  echo "note: $ROOT/AGENTS.md references old session- file names; update after this deploy"
fi

echo "done: $TARGET"
