# Apply the naming and scope rules, per language (bash)

**Completed:** 2026-12-23 (William Emerison Six <billsix@gmail.com>), by the agent in an
overnight batch, on branch `naming-and-scope-2026-12-23`. Created 2026-11-25.

**Source:** github.com/billsix/towersofhanoi
`tasks/apply-naming-and-scope-rules-per-language-across-repositories.md` (the fleet task
that wrote this one).

## The rules

Five naming and scope rules, written per language in the coding standards of
github.com/billsix/runClaudeInContainer `tasks/reference/`: inline a binding used once;
a binding used twice does not automatically earn a name; declare at the point of use;
nest a one-caller helper in its caller (in C, a `static` function directly above it; not
in bash); shadow deliberately where the language allows it.

## Outcome

No change. In scope were the eight files in `bin/`, four of them without a `.sh` name.
None defines a function or assigns a variable that only the script reads (`gitGPGsign`
exports `GPG_TTY` for gpg), so no rule has anything to act on. The survey
(`survey_names_and_scope.py --language bash`) returned no leads.

Out of scope: `tools/format-markdown.sh` and `tools/install-mdformat.sh`, copies of the
fleet's shared scripts, and Emacs Lisp, which the rules are not written for.

## Verification

None needed: no code changed.
