# The overlay template's `shell-exec` guard: a make test, not a shell test

**Done:** 2026-12-02 (decision: William Emerison Six <billsix@gmail.com>, 2026-12-02)

**Part of:** the fleet fan-out github.com/billsix/runClaudeInContainer `tasks/archive/2026/12/02/fix-shell-exec-cmd-guard.md`

The `shell-exec` bullet of `.ai-coding-conventions.personal.template.md` prescribed the guard
`@[ -n "$(SCRIPT)$(CMD)" ] || { echo usage; exit 2; }`, which pastes `CMD` into a shell test, so a `CMD`
holding `|` or `"` broke it. The bullet now prescribes the make test
`$(if $(strip $(SCRIPT)$(CMD)),,$(error usage: ...))`, as every project's Makefile uses since the fan-out.
