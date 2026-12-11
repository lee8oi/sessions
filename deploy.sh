#!/bin/sh
# deploy.sh — deploy the session kit from this repo to a project root.
# Usage: deploy.sh <project-root>
#
# Copies session-init.md + the three role files into <project-root>.
# - Role files deploy verbatim; drifted copies are overwritten (they are
#   generated extracts, never hand-edited — edit the master, redeploy).
# - session-init.md is MERGED: Root line filled with the target path,
#   existing PROJECT NOTES section preserved.
# Reports (does not create) missing state files and AGENTS.md — those
# belong to the project's PLANNER conversion, not this script.

set -eu

SRC=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
[ $# -eq 1 ] || { echo "usage: deploy.sh <project-root>" >&2; exit 1; }

TARGET=$1
[ -d "$TARGET" ] || { echo "error: not a directory: $TARGET" >&2; exit 1; }
TARGET=$(CDPATH= cd -- "$TARGET" && pwd)

INIT=session-init.md
KIT="$INIT session-planner.md session-executor.md session-auditor.md"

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

# init: fill Root line, splice PROJECT NOTES back in if any.
TMP=$(mktemp)
sed "s|^  Root: .*|  Root: $TARGET|" "$SRC/$INIT" > "$TMP"
if [ -s "$NOTES_FILE" ]; then
  TMP2=$(mktemp)
  sed "/^PROJECT NOTES/r $NOTES_FILE" "$TMP" > "$TMP2"
  mv "$TMP2" "$TMP"
fi
mv "$TMP" "$TARGET/$INIT"
echo "deploy: $INIT (Root: $TARGET)"

# Report only: state files + AGENTS.md are PLANNER conversion work.
for f in session-state.md session-todo.md session-log.md AGENTS.md; do
  [ -f "$TARGET/$f" ] || echo "missing: $TARGET/$f (created during PLANNER conversion)"
done

echo "done: $TARGET"
