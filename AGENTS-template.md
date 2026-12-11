AGENTS TEMPLATE — copy to the project root as AGENTS.md, fill placeholders.
(Front matter is instructions for the converter; do not copy these lines.)

This project uses the session system (three-role protocol: PLANNER /
EXECUTOR / AUDITOR). Master protocol: <KIT_REPO_PATH>/session-protocol.md.

All session files live in sessions/ at this project root.
Project root: <PROJECT_ROOT>

MANDATORY LOAD ORDER — before any work:
1. sessions/session-init.md   (shared structure: file ownership, shared
                               rules, role roster, Root/LOCATION)
2. sessions/session-<role>.md (the role the user declares for this
                               session: planner, executor, or auditor)
3. Only the session files that role section names.

RULES FOR THIS FILESYSTEM
- Every session is started under exactly ONE role, declared by the user.
- If no role is declared, load sessions/session-init.md, then ASK the
  user which role applies. Do not assume.
- Code sessions are EXECUTOR or AUDITOR (verify Max is active). A PLANNER
  task belongs in Lumo Chat — refer the user there.
- sessions/session-state.md, session-todo.md, session-log.md and the role
  files are system files with strict ownership rules (defined in init).
  Never treat sessions/ as scratch space; write only what your role
  allows.
- The legacy file session-handoff.pre-protocol.md (if present) is a
  frozen archive. Read it for historical context only; never write to it.
