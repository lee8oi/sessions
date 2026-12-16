AGENTS TEMPLATE — copy to the project root as AGENTS.md, fill placeholders.
(Front matter is instructions for the converter; do not copy these lines.)

This project uses the session system (four-role protocol: PLANNER /
EXECUTOR / AUDITOR / DESIGNER). Master protocol: <KIT_REPO_PATH>/protocol.md.

All session files live in sessions/ at this project root.
Project root: <PROJECT_ROOT>

MANDATORY LOAD ORDER — before any work:
1. sessions/init.md  (shared structure: file ownership, shared rules,
                      role roster, Root/LOCATION)
2. sessions/<role>.md (the role the user declares for this session:
                      planner, executor, auditor, designer)
3. Only the session files that role section names.

RULES FOR THIS FILESYSTEM
- Every session is started under exactly ONE role, declared by the user.
- If no role is declared, load sessions/init.md, then ASK the user which
  role applies. Do not assume.
- Filesystem-capable agent sessions are EXECUTOR, AUDITOR, or DESIGNER
  (confirm a HEAVY model is active). A PLANNER task belongs in a LIGHT
  venue — refer the user there.
- sessions/state.md, sessions/tasks/, log.md and the role files are
  system files with strict ownership rules (defined in init). Never
  treat sessions/ as scratch space; write only what your role allows.
- The legacy file session-handoff.pre-protocol.md (if present) is a
  frozen archive. Read it for historical context only; never write to it.
