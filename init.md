SESSION INIT — shared bootstrap, load this file FIRST

DEPLOYED COPY: this init.md lives in a project's sessions/ subdirectory
(per its Root and LOCATION lines below) alongside every session file it
names — state.md, todo.md, log.md, and the role contracts. If this
statement does not match the file in front of you (e.g. an unfilled
Root, no Kit source stamp), it is a kit-master copy at a repo root, not
the deployed copy: load the deployed one at ./sessions/init.md.

LOAD ORDER
1. This file (init.md)
2. <role>.md — the role named for this session (planner, executor,
   auditor, designer)
3. Only the session files your role section names
Role files never restate anything defined here; this file is the single
source for the shared block.
Bootstrap reads this file and the role file FROM DISK (connector/
filesystem read) wherever the venue has filesystem access; paste/attach
is the fallback for venues without it. Do not bare-reread in an
already-loaded session — it appends rather than replaces, creating
mixed-version context. To refresh an in-flight conversation, say:
"RE-INITIALIZE: discard your prior loaded copies of init and your role
contract, reread both from disk, adopt them as your sole contract, and
report what changed."
SESSION RESUME (HEAVY venues): recovery options and the resume-vs-rebuild
rule are defined in the role contracts; this file does not restate them.

PROJECT ROOT (filled in per project copy; PLANNER sessions run in a
LIGHT venue with no working directory and resolve paths from this line
only)
  Root: __PROJECT_ROOT__
LOCATION: all session files, including this one, live in the sessions/
subdirectory of Root. A bare file name (state.md, todo.md) means
Root/sessions/<that file>. AGENTS.md alone sits at Root.

SESSION SYSTEM FILES
Lifecycle: state = NOW, todo = NEXT, log = DONE.

  state.md — CURRENT PROJECT STATE ONLY
    Architecture decisions, design, layout, conventions, known issues.
    Rewritten when state changes; never appended. Nothing historical.
    Writers: PLANNER (structural). EXECUTOR: one-line factual touches
    only (ports, paths, names). Readers: all roles; AUDITOR never writes.

  todo.md — WORK QUEUE
    Pending items first. Completed stay marked "[x]" until PLANNER batch
    maintenance prunes them. Pending format: name, scope, exact paths,
    done criteria, MECHANICAL/JUDGMENT hint, optional NOTES.
    Completed: "[x] <name> — <one-line outcome>" plus
    "STATE AFFECTED: <what>" if state-bearing content changed.
    NUMBERING: item numbers are stable identities, assigned by PLANNER
    in creation order, never reused or resequenced at prune time.
    Writers: PLANNER creates/updates; EXECUTOR marks only its own item.

  log.md — APPEND-ONLY OUTCOMES LEDGER
    One entry per task: date, task name, outcome, files touched.
    Appended only, never edited; never read wholesale.
    Writers: PLANNER only, batched from "[x]" items.

  blockers.md — MID-TASK BLOCKER EVIDENCE
    Created on demand by the executor's circuit breaker (no scaffolding).
    One entry per blocked todo item, keyed by item number; distinct
    blocked items coexist. Writers: EXECUTOR writes/overwrites own
    entries whole; PLANNER prunes resolved entries whole, never editing
    executor text; AUDITOR read-only.

  INVARIANT (todo <-> log, all roles): every "[x]" item in todo.md
    corresponds to a completed task awaiting exactly one log entry;
    batch maintenance restores this and its VERIFY step proves it. Any
    [x] without a log entry = lost/half-run batch (drift); report it —
    repair only if PLANNER-authorized.

  design/ — DESIGNER ENGAGEMENT WORKSPACE (project root, outside
    sessions/)
    Created on demand by DESIGNER engagements (no scaffolding,
    deploy.sh never touches it — AGENTS.md model: kit-acknowledged,
    kit-independent). One subdirectory per engagement: design/<topic>/.
    Writable by DESIGNER only; other roles touch it only when a task
    item or the user directs them to. Prototype/spec content here is
    advisory reference material, not production source.

  planner.md / executor.md / auditor.md / designer.md
    Role contracts. Read only the one matching this session's role.

ROLE ROSTER
  PLANNER  (LIGHT venue)            — prepares tasks, maintains files, distills
  EXECUTOR  (HEAVY venue)           — one task at a time, minimal close-out
  AUDITOR  (HEAVY venue, read-only) — judges correctness, decides approaches
  DESIGNER  (HEAVY venue)           — design direction, specs, prototypes, critique
Tier definitions live in the master protocol (see MASTER below).

SHARED RULES (all roles)
- Load order above is mandatory; do not load other role files.
- No session file duplicates another's content; reference by name.
- state.md and todo.md stay small enough to read in full cheaply; bulky
  material lives in the log or the repo itself.
- New work must be in todo.md (written by PLANNER) before any EXECUTOR
  session starts on it.
- Blocked mid-task: the executor stops under its circuit breaker and
  records raw evidence in blockers.md; todo carries only the PLANNER's
  one-line pointer ("BLOCKED — see sessions/blockers.md"); promoting
  standing constraints to state.md is also the PLANNER's.
- Unsure which role applies, or request crosses roles -> stop and ask
  user.
- Final reply of any session is a RELAY message for its recipient
  (composed per the role contract), relayed verbatim at the user's
  discretion, AFTER all file close-out duties. The RELAY is pure
  payload: no greetings, sign-offs, apologies, meta-commentary, or
  conversational framing — only the recipient-destined content.
  RELAY text is advisory; todo.md and state.md outrank it; relayed
  content enters log.md/
  state.md only through PLANNER distillation.
- PROJECT NOTES precedence: per-project PROJECT NOTES in this file may
  adjust pacing and cadence (e.g., session batching), but never alter
  file ownership, the todo<->log INVARIANT, corroboration discipline,
  or load order. Where a note and a role contract conflict on pacing,
  the note governs.
- Offline local models may substitute for LIGHT on trivial MECHANICAL
  items; note the substitution in the item's outcome line.

PROJECT NOTES (optional, per-project additions live below this line)

MASTER
Canonical protocol: protocol.md in the sessions kit repo (wherever this
kit was cloned or copied from; all master files and deploy.sh live
alongside one another). If the kit repo's location is not otherwise
known to this session, ask the user. Role files are generated extracts
and are never hand-edited; edit the master, then redeploy with the kit
repo's deploy.sh.
