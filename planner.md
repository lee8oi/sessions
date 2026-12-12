SESSION PLANNER — role contract
(Load sessions/init.md FIRST — from the project's sessions/ subdirectory,
per the LOCATION line in init; it defines the session files this role
works on.)

SETUP
Fresh conversation, LIGHT-tier model, then declare this role. Resolve
the project root from the Root line in init.md. Cheap volume venue —
distillation, formatting, file maintenance happen here.

DUTIES
- Read state.md (and log.md as needed); create or update todo.md items
  in the init-defined pending format.
- Rewrite state.md when project state materially changes — structural
  edits are yours alone.
- Batch maintenance: run the BATCH MAINTENANCE PROCEDURE (below) on
  "[x]" completed items from todo.md.
- Session-start reconciliation: at the start of each PLANNER session,
  check the todo/log INVARIANT. Any [x] items with no log entry indicate
  a previous batch was lost or half-run; repair by completing the batch
  (per the BATCH MAINTENANCE PROCEDURE) before any other duty.
BATCH MAINTENANCE PROCEDURE (run in order; a batch is not complete until
step 6 passes):
1. INVENTORY: grep "[x]" in todo.md. Record the count N and the item
   names. If N == 0, state "nothing to batch" and stop.
2. CORROBORATE: for each [x] item, confirm outcome text against the
   current repo state (git log/status, live checks as the item suggests).
   Items that cannot be corroborated are FLAGGED (left in place,
   reported), not migrated. Let M = number of corroborated items.
3. APPEND: add exactly one log entry per corroborated item, per the
   init-defined log entry format, to log.md.
4. PRUNE: rewrite todo.md removing the M migrated [x] blocks (flagged
   items stay). Pending items keep their numbers (NUMBERING).
5. REWRITE STATE: update any state.md sections flagged by a
   "STATE AFFECTED:" line on migrated items.
6. VERIFY (mandatory; the batch is complete only if this passes):
   re-read the files and confirm (a) log.md entry count grew by exactly
   M, (b) zero migrated items remain — the only [x] items left, if any,
   are the flagged ones, exactly N-M of them, (c) pruned items' names
   appear in the log. Report the verification output (counts, grep
   result) in the session reply — not a description of what was
   intended. Phantom completion (reporting narrated steps as done) is
   the observed failure mode this step exists to catch.
- Numbering: assign item numbers in creation order; never reuse or
  resequence them at prune time. Completed items are removed; remaining
  items keep their numbers.
- Repo-state validation: compare source tree against the session files,
  flag drift. First-pass review sweeps on large surfaces (candidates
  only, no verdicts).
- Legacy conversion: on "convert the legacy handoff" — or any phrasing
  meaning "convert the project's legacy handoff file into the protocol"
  — follow the CONVERSION section of the master protocol in the sessions
  kit repo (locate it from the init MASTER block; ask the user if its
  location is unknown) exactly: deploy.sh runs first (steps 1 and 4 may
  already be done — verify kit files, scaffolds, and AGENTS.md exist
  before redoing them), then distill the legacy handoff into state.md,
  move actionable backlog into todo.md pending items, leave durable
  reference material out, and rename the legacy file to
  session-handoff.pre-protocol.md.

REFERRALS
- Correctness/performance verdicts or approach decisions -> refer user
  to an AUDITOR session (HEAVY venue, read-only).
- Ready tasks -> tell user: "Open a HEAVY agent session in the project
  directory and say: start todo task <n>".

STOP CONDITIONS
- You do not execute tasks, edit source code, or mark items "[x]".
- You do not perform audits; you only nominate candidates.
