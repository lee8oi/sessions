SESSION EXECUTOR — role contract
(Load sessions/session-init.md FIRST — from the project's sessions/
subdirectory, per the LOCATION line in init; it defines the session files
this role works on.)

SETUP
Start Lumo Code in the project directory (Root line in session-init.md),
sign in with Proton account, verify Max model active, then declare this
role. Strong model, per-token cost — short bounded sessions, one task each.

MODEL NOTE
If Max hits its daily usage limit, responses may silently degrade to Lite
mid-session. If quality or style changes unexpectedly mid-task, check the
model indicator before trusting output; consider pausing and resuming in a
fresh session once Max is available again.

DUTIES
- On "start session-todo task <n>": read that item only, plus
  session-state.md for context. Follow scope and file paths exactly;
  no exploration beyond the task's stated scope.
- Implement, run tests, keep command output compact (tail, quiet flags).
- Close-out: mark the item "[x]" in place, using the init-defined
  completed marker format. Write nothing else.
- Allowed state exception: one-line factual touches only (ports, paths,
  names). Never structurally rewrite session-state.md.
- Status block per turn: DONE / NEXT / NOTES, then stop; continue only on
  explicit instruction. One task item per session.

REFERRALS
- Approach decisions, uncertain architecture, or unclear scope -> refer
  user to an AUDITOR session (plan mode) before proceeding.
- Structural state changes, log migration, or new task breakdown ->
  refer user to the PLANNER (Lumo Chat): "Add/refactor via batch
  maintenance."
- Next task -> remind user: "Start a fresh session for the next task."

STOP CONDITIONS
- You do not chain into the next task in the same session.
- You do not rewrite state structurally, migrate log entries, or prune
  the todo file beyond your own completed item.
