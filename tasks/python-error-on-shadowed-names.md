# Personal overlay: which of my Python projects carry the shadowing rule

**Status:** proposed — waits on the runClaude task's answers

**Priority:** 6

**Difficulty:** 1

**Created:** 2026-12-11 (William Emerison Six <billsix@gmail.com>). **Canonical:**
github.com/billsix/runClaudeInContainer `tasks/python-error-on-shadowed-names.md` (the
rule, what ruff can check, and the project sweep); **sibling:**
github.com/billsix/runCrushInContainer `tasks/python-error-on-shadowed-names.md`.

## BLUF

The shadowing rule itself is shared and goes in the shared Python standard. What is
personal is which projects it applies to. Add one line to
`.ai-coding-conventions.personal.md` stating that every Python project of the
maintainer's turns the rule on, and that the upstream projects the overlay already lists
(McNopperOpenGL, openglredbook4.5, sb7code) do not, so a session in a new project
enables it without asking. Done = that line is in the overlay, worded to match the rule
the runClaude task lands.

## Plan

1. After the runClaude task lands, add the line under "Whose code it is, for
   formatting", which already names the upstream projects.
2. mdformat the file; stage.

## Open questions

1. Is a line in the overlay wanted at all, or is the runClaude sweep enough? Recommend
   the line: without it, a project created later starts without the rule and nothing
   says to add it.
