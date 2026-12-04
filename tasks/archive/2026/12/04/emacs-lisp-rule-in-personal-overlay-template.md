# State the `lexical-binding` rule in the personal overlay template's Emacs bullet

**Created:** 2026-12-04 (William Emerison Six <billsix@gmail.com>: "if there's a
reference doc for emacs lisp in runClaudeInContainer and runCrushInContainer or dotfiles
personal .ai file, update it, if it doesn't exist, create it, and make sure to specify
that each emacs file should have whatever it is that we are doing here").

**Done:** 2026-12-04, on branch `emacs-lexical-binding-cookies`.

No Emacs Lisp reference doc existed in dotfiles, runClaudeInContainer or
runCrushInContainer. The standard was written once, as
github.com/billsix/runClaudeInContainer `tasks/reference/emacs-lisp-coding-standard.md`
(task: `tasks/archive/2026/12/04/emacs-lisp-reference-doc.md` there), and mirrored into
runCrushInContainer. In dotfiles, the Emacs bullet of
`.ai-coding-conventions.personal.template.md` (the half of the overlay a session reads
before creating or conforming a project's `.emacs.d`) gained one sentence: line 1 of
every `.emacs.d/*.el` outside `elpa/` is `;; -*- lexical-binding: t; -*-`. The sentence
names the check script and the standard.

The always-loaded `.ai-coding-conventions.personal.md` was left unchanged. It holds only
maintainer-specific facts, and the shared `CLAUDE.md` in runClaudeInContainer already
lists the new standard in its coding-standards section and read-on-demand list.
