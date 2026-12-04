# State the `lexical-binding` rule in the personal overlay template's Emacs bullet

**Status:** in progress

**Priority:** 3

**Difficulty:** 1

**Created:** 2026-12-04 (William Emerison Six <billsix@gmail.com>: "if there's a
reference doc for emacs lisp in runClaudeInContainer and runCrushInContainer or dotfiles
personal .ai file, update it, if it doesn't exist, create it, and make sure to specify
that each emacs file should have whatever it is that we are doing here").

## BLUF

The personal overlay template (`.ai-coding-conventions.personal.template.md`) is what a
session reads before creating or conforming a project's `.emacs.d`. Its Emacs bullet
lists the helm and LSP rules but not the new line-1 `lexical-binding` cookie. Add one
sentence pointing at github.com/billsix/runClaudeInContainer
`tasks/reference/emacs-lisp-coding-standard.md`. Done means the bullet states the rule.
The always-loaded overlay (`.ai-coding-conventions.personal.md`) needs no change: the
shared `CLAUDE.md` already lists the new standard.
