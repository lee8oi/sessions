SESSION INIT — shared bootstrap, load this file FIRST

LOAD ORDER
1. This file (session-init.md)
2. session-<role>.md — the role named for this session (planner, executor, auditor)
3. Only the session files your role section names
Role files never restate anything defined here; this file is the single
source for the shared block.

PROJECT ROOT (filled in per project copy; PLANNER sessions in Lumo Chat
have no working directory and resolve paths from this line only)
  Root: __PROJECT_ROOT__
LOCATION: all session-* files, including this one, live in the
sessions/ subdirectory of Root. A bare session-<name>.md reference means
Root/sessions/<name>.md. AGENTS.md alone sits at Root.

SESSION SYSTEM FILES
Lifecycle: state = NOW, todo = NEXT, log = DONE.

  session-state.md — CURRENT PROJECT STATE ONLY
    Architecture decisions, design, layout, conventions, known issues.
    Rewritten when state changes; never appended. Nothing historical.
    Writers: PLANNER (structural). EXECUTOR: one-line factual touches only
    (ports, paths, names). Readers: all roles; AUDITOR never writes.

  session-todo.md — WORK QUEUE
    Pending items first. Completed stay marked "[x]" until PLANNER batch
    maintenance prunes them. Pending format: name, scope, exact paths,
    done criteria, MECHANICAL/JUDGMENT hint, optional NOTES.
    Completed: "[x] <name> — <one-line outcome>" plus
    "STATE AFFECTED: <what>" if state-bearing content changed.
    NUMBERING: item numbers are stable identities, assigned by PLANNER in
    creation order, never reused or resequenced at prune time.
    Writers: PLANNER creates/updates; EXECUTOR marks only its own item.

  session-log.md — APPEND-ONLY OUTCOMES LEDGER
    One entry per task: date, task name, outcome, files touched.
    Appended only, never edited; never read wholesale.
    Writers: PLANNER only, batched from "[x]" items.

  INVARIANT (todo <-> log, all roles): every "[x]" item in session-todo.md
    corresponds to a completed task awaiting exactly one log entry;
    batch maintenance restores this and its VERIFY step proves it. Any
    [x] without a log entry = lost/half-run batch (drift); report it —
    repair only if PLANNER-authorized.

  session-planner.md / session-executor.md / session-auditor.md
    Role contracts. Read only the one matching this session's role.

ROLE ROSTER
  PLANNER  (Lumo Chat + Lite)    — prepares tasks, maintains files, distills
  EXECUTOR  (Lumo Code + Max)    — one task per session, minimal close-out
  AUDITOR  (Lumo Code + Max, plan mode) — judges correctness, decides approaches

SHARED RULES (all roles)
- Load order above is mandatory; do not load other role files.
- No session file duplicates another's content; reference by name.
- session-state.md and session-todo.md stay small enough to read in full
  cheaply; bulky material lives in the log or the repo itself.
- New work must be in session-todo.md (written by PLANNER) before any
  EXECUTOR session starts on it.
- Blockers go in NOTES on the affected item, and into session-state.md if
  they are standing project constraints (flag for PLANNER).
- Unsure which role applies, or request crosses roles -> stop and ask user.
- Local Ollama may substitute for trivial MECHANICAL items offline; note the
  substitution in the item's outcome line.

PROJECT NOTES (optional, per-project additions live below this line)

MASTER
Canonical protocol: session-protocol.md in the sessions kit repo (wherever
this kit was cloned or copied from; all master files and deploy.sh live
alongside one another). If the kit repo's location is not otherwise
known to this session, ask the user. Role files are generated extracts
and are never hand-edited; edit the master, then redeploy with the kit
repo's deploy.sh.
