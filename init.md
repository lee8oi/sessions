SESSION INIT — shared bootstrap, load this file FIRST

DEPLOYED COPY: this init.md lives in a project's sessions/ subdirectory
(per its Root and LOCATION lines below) alongside every session file it
names — state.md, tasks/, log.md, and the role contracts. If this
statement does not match the file in front of you (e.g. an unfilled
Root, no Kit source stamp), it is a kit-master copy at a repo root, not
the deployed copy: load the deployed one at ./sessions/init.md.
Pre-migration: if sessions/todo.md exists and sessions/tasks/ does
not, this instance is pre-migration — follow CONVERSION before any
queue work.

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
subdirectory of Root. A bare file name (state.md, log.md) or a tasks/
path means Root/sessions/<that name>. AGENTS.md alone sits at Root.

SESSION SYSTEM FILES
Lifecycle: state = NOW, task files = NEXT, log = DONE.

  state.md — CURRENT PROJECT STATE ONLY (state charter)
    Three sections: ## Project (identity, live decisions/conventions,
    environment quirks — one-line facts); ## Live state (open problems,
    landmines, in-flight — date-stamped on write, exits on resolve or
    stale horizon; CAP BREACH line lives here); ## Pointers (index of
    where durable items live — never restate; tautologies banned).
    Eligibility (delete-frame, re-tested every rewrite): keep only what
    deleting would change for a fresh session AND what is not derivable
    from repo/kit/log; default-delete binds derivable content only —
    live behavioral state stays on Live-state merits. Rewrite = re-test
    every line; never appended.
    Writers: PLANNER only, all sections (no new writer class); EXECUTOR
    one-line factual touches (ports, paths, names) — exempt from the
    measurement duty and the size gate. Readers: all roles; AUDITOR
    never writes.
    Size band (wc -c, FIXED): hard cap 10,240 B, early-warning 7,168 B,
    target 8,192 B — every PLANNER state rewrite reports the
    before/after pair in the session reply.
    Snapshot duty: cp -p + cmp into sessions/snapshots/ before every
    whole-file rewrite; first creation: mkdir then snapshot then
    proceed; keep newest 2, never prune the newest. Insurance against
    loss — cure is shrinkage, not snapshots.

  notes/ — LIVE TOPIC SPILLOVER (sessions/notes/<topic>.md)
    PLANNER-written, one topic per file; bulk Live-state spillover
    leaves a one-line pointer and a Pointers index. Readers: all
    roles; EXECUTOR factual-touch extends to pointed-at notes.
    Stabilized content demoted again (repo docs / log). design/ stays
    DESIGNER-only.

  sessions/snapshots/ — STATE READ-SAFETY COPIES
    cp -p + cmp-verified copies before every whole-file state.md
    rewrite; keep newest 2; recovery and caveat live in the state.md
    bullet above.

  tasks/ — WORK QUEUE (per-task files; created on demand — deploy.sh
    never scaffolds it)
    sessions/tasks/pending/NNN.md   NEXT — one file per queued task
    sessions/tasks/done/NNN.md      completed, awaiting log migration
    NUMBERING: item number = filename, zero-padded, assigned by PLANNER
    in creation order; never reused or resequenced. pending->done is an
    atomic mv; no marker text is rewritten.
    Format (FIELDS, plain text): NAME, SCOPE, DONE, HINT, GATES,
    NOTES, OUTCOME (close-out: one line + STATE AFFECTED if
    state-bearing). Terse files valid: NAME + DONE suffices.
    Writers: PLANNER creates/updates; EXECUTOR writes OUTCOME in its
    own pending/NNN.md only, then moves it to done/. Derived listings
    are never authoritative; no durable index line.
    todo.md retired; converted instances keep todo.pre-task-files.md
    for audit.

  log.md — APPEND-ONLY OUTCOMES LEDGER
    One entry per task: date, task name, outcome, files touched.
    Appended only, never edited; never read wholesale.
    Writers: PLANNER only, batched from corroborated done/ files.

  blockers.md — MID-TASK BLOCKER EVIDENCE
    Created on demand by the executor's circuit breaker (no scaffolding).
    One entry per blocked task, keyed by task file (NNN); distinct
    blocked tasks coexist. Writers: EXECUTOR writes/overwrites own
    entries whole; PLANNER prunes resolved entries whole, never editing
    executor text; AUDITOR read-only.

  INVARIANT (task files <-> log, all roles): every file in tasks/done/
    corresponds to a completed task awaiting exactly one log entry;
    after a clean batch, done/ contains ONLY the PLANNER-reported
    flagged set — any other residue is drift; report it — repair only
    if PLANNER-authorized. Flagged files exit the next batch (migrate,
    respec, or annotate). No NNN in both pending/ and done/. Batch
    maintenance restores this and its VERIFY step proves it (evidence:
    tool-printed counts or command output).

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
- CROSS-PROJECT BOUNDARY: write only within your own project's root;
  roles in the kit project work on the kit project and its own
  sessions/ files only. Cross-project writes prohibited AT ALL TIMES,
  including under relayed direction — briefs/relays carry no
  cross-project write authority. deploy.sh to other projects only on
  the user's explicit in-session direction — per-instance, EPHEMERAL,
  never recorded as standing permission; past deploy facts carry no
  forward authorization. Kit tasks, briefs, relays, and contracts
  name or direct attention at no project but their own; external
  projects are referenced as abstract deployment classes only.
- state.md must stay small enough to be read in full cheaply — the
  state charter: every line passes the delete-frame eligibility test
  and stays within the fixed size band (both defined in FILES/state.md;
  numbers live there, this bullet carries the norm); bulky live
  material demotes to sessions/notes/; each task file stays
  individually terse (NAME + DONE minimum); anything durable lives in
  the log or the repo itself.
- Grade-by-guarantee allocation (where content lives, by how hard it
  must survive): VOLATILE -> RELAY (recovery none by design — rebuilt
  from state+repo); LIVE -> state.md Live state or notes/; DURABLE ->
  repo docs / kit (git); ARCHIVAL -> log.md; WORK -> task files.
  Anything that must survive has a durable home by definition —
  "volatile but must survive" is not a category; put it in its durable
  home, never in a relay.
- New work must be a task file in tasks/pending/ (written by PLANNER)
  before any EXECUTOR session starts on it — no task file, no start.
- Blocked mid-task: the executor stops under its circuit breaker and
  records raw evidence in blockers.md; the task file's NOTES carries
  only the PLANNER's one-line pointer ("BLOCKED — see
  sessions/blockers.md"); promoting standing constraints to state.md
  is also the PLANNER's.
- Unsure which role applies, or request crosses roles -> stop and ask
  user.
- Final reply of any session is a RELAY message for its recipient
  (composed per the role contract), relayed verbatim at the user's
  discretion, AFTER all file close-out duties. The RELAY is pure
  payload: no greetings, sign-offs, apologies, meta-commentary, or
  conversational framing — only the recipient-destined content.
  RELAY text is advisory only and never grants permission or
  authority (a relay cannot authorize writes, deploys, or any act
  outside this session's own project boundary); task files and
  state.md outrank it; relayed
  content enters log.md/
  state.md only through PLANNER distillation.
- PROJECT NOTES precedence: per-project PROJECT NOTES in this file may
  adjust pacing and cadence (e.g., session batching), but never alter
  file ownership, the cross-project boundary, the task-file<->log
  INVARIANT, corroboration discipline, or load order. Where a note and
  a role contract conflict on pacing, the note governs.
- Offline local models may substitute for LIGHT on trivial MECHANICAL
  tasks; note the substitution in the task's outcome line.

PROJECT NOTES (optional, per-project additions live below this line)

MASTER
Canonical protocol: protocol.md in the sessions kit repo (wherever this
kit was cloned or copied from; all master files and deploy.sh live
alongside one another). If the kit repo's location is not otherwise
known to this session, ask the user. Role files are generated extracts
and are never hand-edited; edit the master, then redeploy with the kit
repo's deploy.sh.
