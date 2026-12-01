# Run the format gate before every commit an agent makes, and once per batch the way CI does

**Status:** in progress (overnight batch, branch `overnight-2026-12-01`)
**Priority:** 3
**Difficulty:** 2
**Created:** 2026-12-01 (William Emerison Six <billsix@gmail.com>: "when I push to github … it complains that the format check failed. … update it so that before you do a commit yourself, you do a \"make format\"? make a task for that")

## BLUF

Add the rule "run the repository's format gate before every commit you make" to `.ai-coding-conventions.personal.md`, a short section "Before you commit for me" pointing at the shared rule and saying where CI results can be read. Done = the rule is written and
committed. The same rule went into github.com/billsix/runClaudeInContainer (canonical), github.com/billsix/runCrushInContainer and github.com/billsix/dotfiles, each with this task.
