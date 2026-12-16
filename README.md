Sessions kit — four-role AI session protocol (PLANNER / EXECUTOR / AUDITOR / DESIGNER)

State lives in files, sessions carry only their role. Roles bind to two
model tiers — LIGHT (cheap conversational) and HEAVY (agentic, filesystem
access) — never to specific AI products, so any host can supply them.

ROLES AND TIERS
  PLANNER   LIGHT               prepare tasks, maintain files, distill
  EXECUTOR  HEAVY              one task at a time, minimal close-out
  AUDITOR   HEAVY, read-only   judge correctness, decide approaches
  DESIGNER  HEAVY              design direction, specs, prototypes, critique

Routing heuristic: judgment about correctness/approach goes to a HEAVY
model (AUDITOR); design judgment goes to a HEAVY model (DESIGNER);
high-volume fidelity to existing structure goes to a LIGHT model
(PLANNER).

FILES IN THIS REPO
  protocol.md         CANONICAL MASTER — edit here only
  init.md             shared bootstrap block, loaded FIRST by sessions
  planner.md / executor.md / auditor.md / designer.md
                      generated extracts of the master, never hand-edited;
                      protocol.md's REGENERATION section maps master
                      sections to extracts and orders the regen pass
  deploy.sh           deploys the kit into a project's sessions/ subdir
  regen.sh            mechanically regenerates the five extracts from
                      protocol.md (plain run emits; --check diffs
                      against committed extracts, nonzero exit on
                      drift — pre-commit gate)
  scripts/task        task-file operations (kit source; zero policy by
                      construction; NOT installed by deploy.sh — venues
                      copy/invoke from the kit checkout; self-tested on
                      a fixture project)
  AGENTS-template.md  copied to a project root as AGENTS.md at conversion
  VERSION             current kit version, bumped per incremental change

DEPLOYED PER PROJECT (in sessions/ at the project root)
  init.md    shared block + per-project PROJECT NOTES
  planner.md / executor.md / auditor.md / designer.md   role contracts
  state.md   NOW — current project state, rewritten never appended
  tasks/     NEXT — work queue as per-task files: pending/NNN.md,
             done/NNN.md (created on demand, never scaffolded by
             deploy.sh); todo.md retired — converted instances keep
             todo.pre-task-files.md for audit
  log.md     DONE — append-only outcomes ledger
  blockers.md  blocker evidence per blocked task file, created on demand
               by the executor's circuit breaker; PLANNER adds the
               pointer in the task file's NOTES and prunes resolved
               entries
  design/    at the project root (outside sessions/), created on demand
               by DESIGNER engagements — not scaffolded by deploy.sh

New feature ideas route AUDITOR first (approach decision), then PLANNER
(draft task file), then EXECUTOR. Design work routes DESIGNER, then
PLANNER (distill the design doc into task files), then EXECUTOR.

DEPLOYMENT
  ./deploy.sh <project-root>
Creates sessions/, migrates any old session-prefixed files from earlier
kit versions, deploys the five kit files (init merged: Root line filled,
PROJECT NOTES preserved), scaffolds state.md and log.md only if absent
(tasks/ never scaffolded; todo.md not scaffolded — existing copies are
pre-migration legacy), and reports a missing AGENTS.md.

QUICK START (converting a legacy project)
1. ./deploy.sh <project-root>        (kit lands, legacy file untouched)
2. Fresh PLANNER session in a LIGHT venue: attach sessions/init.md +
   sessions/planner.md, declare the role, supply the legacy handoff as
   task material, and follow the CONVERSION section of protocol.md —
   distill the legacy file into state.md, turn backlog into pre-queue
   jots / task files in sessions/tasks/pending/ at promotion, rename
   the legacy file to session-handoff.pre-protocol.md.
3. Create AGENTS.md from AGENTS-template.md with placeholders filled.
4. Start a HEAVY agent session in the project directory and say
   "start task <n>" to execute the first task.

PLANNER sessions: a fresh LIGHT conversation, loaded from disk (init.md +
planner.md) — filesystem/connector reads are the primary bootstrap
method; paste is the fallback for venues without filesystem access.
To refresh a standing PLANNER conversation without restarting, tell it:
"RE-INITIALIZE: discard your prior loaded copies of init and your role
contract, reread both from disk, adopt them as your sole contract, and
report what changed." A bare reread appends and creates mixed-version
context; use RE-INITIALIZE instead.

Session close-outs end with a RELAY message composed for the receiving
role (task brief, execution report, or audit findings) and relayed
verbatim at your discretion; the receiving session treats it as
advisory — task files and state.md outrank any relayed text.
EXECUTOR/AUDITOR sessions: fresh per task, bootstrapped via AGENTS.md;
they self-load from disk at launch.
