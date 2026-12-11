#!/bin/sh
# deploy.sh — deploy the session kit from this repo to a project root.
# Usage: deploy.sh <project-root>
#
# Deploys into <project-root>/sessions/ (created if absent):
#   session-init.md + session-planner.md + session-executor.md +
#   session-auditor.md + empty session-state.md / session-todo.md /
#   session-log.md scaffolds (only if absent — never overwritten).
# - Role files deploy verbatim; drifted copies are overwritten (they are
#   generated extracts, never hand-edited — edit the master, redeploy).
# - session-init.md is MERGED: Root line filled with the PROJECT ROOT
#   (not the sessions/ subdir), existing PROJECT NOTES section preserved.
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

INIT=session-init.md
KIT="$INIT session-planner.md session-executor.md session-auditor.md"
SCAFFOLD_STATE='# CURRENT STATE ONLY. Rewritten, never appended.
'
SCAFFOLD_TODO='# WORK QUEUE. Pending first; completed marked [x].
'
SCAFFOLD_LOG='# APPEND-ONLY OUTCOMES LEDGER. date, task name, outcome, files touched.
'

for f in $KIT; do
  [ -f "$SRC/$f" ] || { echo "error: master missing: $SRC/$f" >&2; exit 1; }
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
for f in session-planner.md session-executor.md session-auditor.md; do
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
echo "deploy: $INIT (Root: $ROOT)"

# State files: scaffold only if absent; existing files are never touched.
for pair in \
  "session-state.md|$SCAFFOLD_STATE" \
  "session-todo.md|$SCAFFOLD_TODO" \
  "session-log.md|$SCAFFOLD_LOG"; do
  f=${pair%%|*}; body=${pair#*|}
  if [ -f "$TARGET/$f" ]; then
    echo "keep existing: $f"
  else
    printf '%s' "$body" > "$TARGET/$f"
    echo "scaffold: $f"
  fi
done

# Report only: AGENTS.md is PLANNER conversion work, lives at project root.
[ -f "$ROOT/AGENTS.md" ] || echo "missing: $ROOT/AGENTS.md (created during PLANNER conversion)"

echo "done: $TARGET"
