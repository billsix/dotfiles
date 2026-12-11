# Personal overlay: which of my Python projects carry the shadowing rule

**Created and completed:** 2026-12-11 (William Emerison Six <billsix@gmail.com>).
**Canonical:** github.com/billsix/runClaudeInContainer
`tasks/archive/2026/12/11/python-error-on-shadowed-names.md` (the rule and the project
sweep).

## What this did

Added "My Python: shadowing a builtin is an error" to
`.ai-coding-conventions.personal.md`: every Python project of the maintainer's turns on
ruff's `A001`, `A002`, `A005`, `PLR1704`, `PLW2901` and `F402`, a new project starts
with them, and the three upstream projects the overlay already names (McNopperOpenGL,
openglredbook4.5, sb7code) do not get them. The rule itself is in the shared Python
standard.

## Decision

William Emerison Six <billsix@gmail.com>, 2026-12-11: yes to the line, so a project
created later starts with the rule.

## Verification

mdformat left both files unchanged on a second run.
