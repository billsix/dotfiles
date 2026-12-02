# The overlay template's `shell-exec` guard: a make test, not a shell test

**Status:** in progress
**Priority:** 3
**Difficulty:** 1
**Created:** 2026-12-02 (William Emerison Six <billsix@gmail.com>)
**Part of:** the fleet fan-out github.com/billsix/runClaudeInContainer `tasks/archive/2026/12/02/fix-shell-exec-cmd-guard.md`

## BLUF

`.ai-coding-conventions.personal.template.md`'s `shell-exec` bullet prescribes the guard
`@[ -n "$(SCRIPT)$(CMD)" ] || { echo usage; exit 2; }`, which a `CMD` holding `|` or `"` breaks. Done means
the bullet prescribes `$(if $(strip $(SCRIPT)$(CMD)),,$(error usage: ...))`.
