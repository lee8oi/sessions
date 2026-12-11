# sessions

Session system for AI-assisted development: a three-role workflow
(PLANNER / EXECUTOR / AUDITOR) with per-project state files. Every session
runs under exactly one role, bootstrapped from two small files, so context
loads per-role and is never rebuilt.

This repo is the canonical master. Projects do not read this repo at run
time — each project root gets its own deployed copy of the kit (see
Deployment).

## The idea

State lives in files, sessions carry only their role:

- session-state.md holds NOW (current project state)
- session-todo.md holds NEXT (work queue)
- session-log.md holds DONE (append-only outcomes ledger)

Because files carry all state, a session only loads the shared structure
plus its one role contract. Cost driver is context accumulation, not turn
count — this keeps each session's context small and stable.

## Roles

  Role      Venue                Does
  --------  -------------------  ----------------------------------------
  PLANNER   Lumo Chat + Lite     prepare tasks, maintain files, distill
  EXECUTOR  Lumo Code + Max      one task per session, minimal close-out
  AUDITOR   Lumo Code + Max,     judge correctness, decide approaches
            plan mode

Routing heuristic: judgment about correctness/approach goes to Max
(AUDITOR); fidelity to existing structure goes to Lite (PLANNER).

## Load order (every session)

    session-init.md        shared structure block (loaded FIRST)
    session-<role>.md      the role contract for this session
    role-named files       only the session files the role names

session-init.md carries the shared block once: file ownership matrix,
shared rules, role roster, and the project Root line. Role files never
restate anything defined in init — that single-sourcing is what keeps the
kit drift-free.

## Kit files (master copies in this repo)

    session-protocol.md    canonical master protocol (edit HERE only)
    session-init.md        shared bootstrap block
    session-planner.md     PLANNER role contract
    session-executor.md    EXECUTOR role contract
    session-auditor.md     AUDITOR role contract
    AGENTS-template.md     template for the per-project AGENTS.md
    deploy.sh              deploys the kit to a project root

## Deployed kit (per project root)

    AGENTS.md                  points Code sessions to init + role file
    sessions/                  all session-* files live here
    ├── session-init.md        copy with the Root line filled in
    ├── session-planner.md     verbatim copy
    ├── session-executor.md    verbatim copy
    ├── session-auditor.md     verbatim copy
    ├── session-state.md       NOW (rewritten, never appended)
    ├── session-todo.md        NEXT (pending first, completed marked [x])
    └── session-log.md         DONE (append-only, never read wholesale)

## Deployment

    ./deploy.sh <project-root>

Creates <project-root>/sessions/ and deploys the four kit files into it.
session-init.md is merged, not overwritten: the Root line is filled with
the project ROOT and the target's PROJECT NOTES section is preserved.
Role files deploy verbatim — drifted copies are overwritten with a
warning (they are generated extracts, never hand-edited). The three
state files are scaffolded only if absent; existing state files are
never touched. A missing AGENTS.md is reported, not created.

## Converting a legacy project

For a project with a preexisting session-handoff.md:

1. Run deploy.sh <project-root>. Legacy file is left untouched at the
   root; kit + scaffolds land in sessions/.
2. New PLANNER session (Lumo Chat + Lite): attach
   sessions/session-init.md + sessions/session-planner.md, declare the
   role, supply the legacy handoff as task material.
3. Convert: distill legacy handoff into sessions/session-state.md
   (CURRENT STATE ONLY), move actionable backlog into
   sessions/session-todo.md pending items, leave durable reference
   material out of state, rename the legacy file to
   session-handoff.pre-protocol.md.
4. Create AGENTS.md from AGENTS-template.md with placeholders filled
   (<PROJECT_ROOT>, kit repo path).

Full procedure: CONVERSION section in session-protocol.md.

## Bootstrap

Lumo Chat (PLANNER): attach/paste sessions/session-init.md +
sessions/session-planner.md; the Root and LOCATION lines in init resolve
the project directory and the sessions/ subdir.

Lumo Code (EXECUTOR / AUDITOR): start in the project directory; AGENTS.md
directs the session to load init first, then the role file. Verify Max
before declaring the role.

Every session is declared with its role name at start. A session that
crosses roles stops and asks the user.

## Maintenance rules

- Edit session-protocol.md (the master) only. The kit files are generated
  extracts and are never hand-edited.
- When the master changes, regenerate the four kit files and redeploy to
  every converted project root with deploy.sh (preserves PROJECT NOTES
  and existing state files). Keep per-project additions in each
  deployed init's PROJECT NOTES section.
- PLANNER batch maintenance migrates [x] items from todo to log and
  rewrites state sections flagged "STATE AFFECTED".

## Terminology

- STATE AFFECTED: flag on a completed todo item marking changed state-
  bearing content for PLANNER rewrite. Legacy copies may still say
  "HANDOFF AFFECTED" — treat as equivalent.
- session-state.md was formerly session-handoff.md; same file, renamed to
  match its actual content (current state, not a handoff summary).

Canonical full protocol: session-protocol.md in this repo.
