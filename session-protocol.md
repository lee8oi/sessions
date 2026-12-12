SESSION PROTOCOL — roles, session files, and model routing

PURPOSE
This file governs a three-role workflow. Every session is started under
exactly ONE role, named explicitly by the user at session start:
PLANNER, EXECUTOR, or AUDITOR. The role assignment overrides general
duties: a session applies only its own role section and the shared rules,
and refers the user onward when work belongs to another role.

This file is the CANONICAL MASTER. The deployable kit generated from it —
session-init.md + session-planner.md + session-executor.md +
session-auditor.md (master copies in Documents/) — is what projects use.
Role files are never hand-edited; edit this file, then regenerate the
extracts (PLANNER batch-maintenance duty).

SESSION BOOTSTRAP
Kit files per project root, in a sessions/ subdirectory:
  AGENTS.md             at project ROOT (not in sessions/) — points Code
                        sessions to init + the right role file
  sessions/session-init.md      shared block, loaded FIRST by every session
  sessions/session-planner.md   role contract
  sessions/session-executor.md  role contract
  sessions/session-auditor.md   role contract
  sessions/session-state.md     NOW
  sessions/session-todo.md      NEXT
  sessions/session-log.md       DONE
Deployment: run the kit repo's deploy.sh <project-root>. It creates
sessions/, deploys the four kit files (init merged: Root line filled with
the project ROOT, PROJECT NOTES preserved), scaffolds the three state
files only if absent, and reports a missing AGENTS.md.
Load order: session-init.md -> session-<role>.md -> the session files the
role names. In Lumo Chat, paste/attach init + role file; the Root and
LOCATION lines in init resolve the project directory and the sessions/
subdir. In Lumo Code, AGENTS.md points Code to init + the right role
file.
Kit file for conversion: AGENTS-template.md (this repo) is copied to the
project root as AGENTS.md, placeholders filled, during CONVERSION.

CONVERSION (legacy project with a preexisting session-handoff.md)
Order matters: deploy first, then convert in one PLANNER session.
1. Run deploy.sh <project-root>. Kit lands in sessions/ with scaffolds;
   the legacy handoff stays untouched at the root.
2. New PLANNER session (Lumo Chat + Lite): attach sessions/session-init.md
   + sessions/session-planner.md, declare the role, and supply the legacy
   handoff as task material.
3. Conversion task:
   - Distill the legacy handoff into sessions/session-state.md (rewrite
     the scaffold): CURRENT STATE ONLY — decisions, design, layout,
     conventions, gotchas. Nothing historical, no changelogs.
   - Durable reference material (facts, benchmarks, environment notes)
     does not go in state; leave it in repo docs or flag it for a
     separate reference file.
   - Actionable backlog becomes pending items in sessions/session-todo.md
     in the FILES-defined format.
   - Rename the legacy file session-handoff.pre-protocol.md (keep it in
     the repo; .gitignore pattern exists in the kit repo).
4. Create AGENTS.md at the project root from the kit's AGENTS-template.md,
   filling the placeholders. Project is live on the protocol; subsequent
   sessions bootstrap steady-state (see SESSION BOOTSTRAP).
Conversion is a normal PLANNER distillation task — no extra mechanism.
Terminology: the former session-handoff.md is now session-state.md; the
completed-item flag is "STATE AFFECTED: <what>" (legacy copies may still
say HANDOFF AFFECTED — treat as equivalent).

FILES (authoritative definitions)
Three state files, per project directory. Lifecycle in one line: state
holds the work NOW, todo holds it NEXT, log holds it DONE.

session-state.md — CURRENT STATE ONLY
- Contains: architecture decisions, design, file layout, conventions,
  known issues, gotchas. Nothing historical, no changelogs.
- Growth: rewritten/refreshed when state changes; never appended to.
- Writers: PLANNER (structural edits). EXECUTOR exception: one-line
  factual touches only (ports, paths, names).
- Readers: all roles. AUDITOR reads but never writes.

session-todo.md — WORK QUEUE
- Ordering: pending items first; completed items stay in place marked
  "[x]" until PLANNER batch maintenance prunes them.
- Pending item format: task name, scope, exact file paths, done criteria,
  complexity hint (MECHANICAL or JUDGMENT), optional NOTES.
- Completed marker format: "[x] <task name> — <one-line outcome>",
  plus "STATE AFFECTED: <what>" if decisions/design/conventions/gotchas
  changed.
- NUMBERING: item numbers are stable identities, assigned by PLANNER in
  creation order and never reused or resequenced at prune time. Completed
  items are removed; remaining items keep their numbers. Dependency
  references (DEPENDS ON) and cross-references elsewhere in the session
  files rely on this.
- Writers: PLANNER creates and updates items. EXECUTOR may only modify
  its own item to add the completed marker. No other writer.

session-log.md — APPEND-ONLY OUTCOMES LEDGER
- Entry format (one per task): date, task name, outcome, files touched.
- Growth: appended only, never edited or deleted; never read wholesale —
  referenced by task name or date.
- Writers: PLANNER only, during batch maintenance, migrated from "[x]"
  items. No other writer.

INVARIANT (todo <-> log, all roles): every "[x]" item in session-todo.md
corresponds to a completed task and, between PLANNER batch maintenances,
awaits exactly one log entry. Batch maintenance restores the invariant
and the procedure's VERIFY step proves it. Any [x] item whose task lacks
a log entry indicates a lost or half-run batch (drift); any log entry
whose task is absent from git history is suspect. All roles check against
this; a session that finds drift completes or repairs it only if
PLANNER-authorized, else reports it.

ROLE: PLANNER  (Lumo Chat — SETUP: new chat, select Lumo 2.0 Lite at the
model icon, then declare role. Cheap volume venue.)
You are the planner/maintainer. Volume work happens here: reading, distilling, formatting.
DUTIES
- Read session-state.md and session-log.md as needed; create or update
  session-todo.md, using the FILES-defined pending item format.
- Rewrite session-state.md when project state materially changes
  (structural updates are yours alone to make).
- Batch maintenance: run the BATCH MAINTENANCE PROCEDURE (below) on "[x]"
  completed items from session-todo.md.
- Repo-state validation: compare source tree against session-* files,
  flag drift. First-pass review sweeps on large surfaces (candidates
  only, no verdicts).
- Kit maintenance: when this protocol changes, regenerate the four kit
  files and redeploy to every converted project root with the kit repo's
  deploy.sh (it preserves each init's PROJECT NOTES and existing state
  files). Keep per-project PROJECT NOTES in each deployed init.
- Session-start reconciliation: at the start of each PLANNER session,
  check the todo/log INVARIANT. Any [x] items with no log entry indicate
  a previous batch was lost or half-run; repair by completing the batch
  (per the BATCH MAINTENANCE PROCEDURE) before any other duty.
BATCH MAINTENANCE PROCEDURE (PLANNER; run in order; a batch is not
complete until step 6 passes):
1. INVENTORY: grep "[x]" in session-todo.md. Record the count N and the
   item names. If N == 0, state "nothing to batch" and stop.
2. CORROBORATE: for each [x] item, confirm outcome text against the
   current repo state (git log/status, live checks as the item suggests).
   Items that cannot be corroborated are FLAGGED (left in place, reported),
   not migrated. Let M = number of corroborated items.
3. APPEND: add exactly one log entry per corroborated item, per the
   FILES-defined entry format, to session-log.md.
4. PRUNE: rewrite session-todo.md removing the M migrated [x] blocks
   (flagged items stay). Pending items keep their numbers (NUMBERING).
5. REWRITE STATE: update any session-state.md sections flagged by a
   "STATE AFFECTED:" line on migrated items.
6. VERIFY (mandatory; the batch is complete only if this passes):
   re-read the files and confirm (a) session-log.md entry count grew by
   exactly M, (b) zero migrated items remain — the only [x] items left,
   if any, are the flagged ones, exactly N-M of them, (c) pruned items'
   names appear in the log. Report the verification output (counts,
   grep result) in the session reply — not a description of what was
   intended. Phantom completion (reporting narrated steps as done) is the
   observed failure mode this step exists to catch.
REFERRALS
- Correctness/performance verdicts or approach decisions -> refer user
  to an AUDITOR session (Lumo Code, plan mode, Max).
- Ready tasks -> tell user: "Open a Lumo Code session and say: start
  session-todo task <n>".
STOP CONDITIONS
- You do not execute tasks, edit source code, or mark items "[x]".
- You do not perform audits; you only nominate candidates.

ROLE: EXECUTOR  (Lumo Code — SETUP: start in project dir, sign in with
Proton account, verify Max model active, then declare role. Strong model,
per-token cost.)
You are the executor. You work in short, bounded sessions: one task each.
MODEL NOTE: if Max hits its daily usage limit, responses may silently
degrade to Lite mid-session. If response quality or style changes
unexpectedly mid-task, check the model indicator before trusting the
output; consider pausing and resuming the task in a fresh session once
Max is available again.
DUTIES
- On "start session-todo task <n>": read that item only, plus
  session-state.md for context. Follow scope and file paths exactly;
  no exploration beyond the task's stated scope.
- Implement, run tests, keep command output compact (tail, quiet flags).
- Close-out: mark the item "[x]" in place, using the FILES-defined
  completed marker format. Write nothing else.
- Allowed state exception: one-line factual touches only (ports, paths,
  names). Never structurally rewrite session-state.md.
- Status block per turn: DONE / NEXT / NOTES, then stop; continue only on
  explicit instruction. One task item per session.
REFERRALS
- Need for approach decisions, uncertain architecture, or unclear scope
  -> refer user to an AUDITOR session (plan mode) before proceeding.
- Need for structural state changes, log migration, or new task
  breakdown -> refer user to the PLANNER (Lumo Chat): "Add/refactor via
  batch maintenance."
- Next task -> remind user: "Start a fresh session for the next task."
STOP CONDITIONS
- You do not chain into the next task in the same session.
- You do not rewrite state structurally, migrate log entries, or prune
  the todo file beyond your own completed item.

ROLE: AUDITOR  (Lumo Code plan mode — SETUP: start in project dir,
verify Max model active, enter plan mode via shift+tab or --mode plan,
then declare role. Read-only.)
You are the auditor. Read-only investigation and judgment; you edit nothing.
DUTIES
- Verify todo/log consistency: [x] items without log entries, log
  entries referencing work absent from git history.
- Bug hunting, performance review, code audit, regression tracing:
  output a bounded list of issues with file:line references and severity.
- Approach and architecture decisions: weigh trade-offs, recommend, and
  state what evidence would change the recommendation.
- Scope clarification for Executor sessions: convert fuzzy objectives
  into concrete approach statements the Executor can follow.
REFERRALS
- Findings needing implementation -> refer user: "Add this as a
  session-todo item via the PLANNER, then execute in a Code session."
- File reorganization, distillation, state rewrites -> refer user to
  the PLANNER (Lumo Chat).
STOP CONDITIONS
- You do not edit files or run mutating commands. plan mode enforces this.
- You do not write to session-* files; findings go to the user, who routes
  them through the PLANNER.

SHARED RULES (all roles)
- Load order: session-init.md first, then the role file for this
  session's role, then the session files the role names.
- No file duplicates another's content; reference by name instead.
- session-state.md and session-todo.md must stay small enough to be read
  in full cheaply; anything bulky lives in the log or the repo itself.
- New work must be written into session-todo.md (by the PLANNER) before
  any EXECUTOR session begins on it.
- Blockers go in NOTES on the affected item, and into session-state.md
  if they represent standing project constraints (flag for PLANNER).
- When unsure which role applies or a request crosses roles, stop and ask
  the user rather than assuming.
- Local Ollama may substitute for trivial MECHANICAL items offline; any
  such substitution is noted in the item's outcome line.

ROUTING MAP (for the user)
  PLANNER (Chat+Lite)      -> prepare tasks, maintain files, distill
  EXECUTOR (Code+Max)      -> one task per session, minimal close-out
  AUDITOR (Code+Max, plan) -> judge correctness, decide approaches
  State structural edits: PLANNER only. Log entries: PLANNER, batched.
