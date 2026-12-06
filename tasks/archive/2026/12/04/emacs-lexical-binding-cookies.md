# Add `lexical-binding` cookies to the Emacs config

**Created:** 2026-12-04 (William Emerison Six <billsix@gmail.com>: "please research and
make a task to fix it for dotfiles", about three `Missing ‘lexical-binding’ cookie`
warnings for `init.el`, `helm.el` and `preferences.el`).

**Done:** 2026-12-04, on branch `emacs-lexical-binding-cookies`.

Emacs 31.1 (Fedora 45) warns when it loads an Emacs Lisp file whose first line has no
`lexical-binding` cookie (NEWS, "Lexical binding": "Loading a file displays a warning if
there is no 'lexical-binding' cookie"). The 6 files in `.emacs.d/` lacked it.
`;; -*- lexical-binding: t; -*-` was prepended as line 1 of `init.el`,
`bills-preferences.el`, `helm.el`, `c++-mode.el`, `python-mode.el` and
`install-melpa-packages.el`. That spelling is "Rule 1" of
github.com/billsix/runClaudeInContainer `tasks/reference/emacs-lisp-coding-standard.md`.

## Findings

- **The pasted warning came from a project container, not from this config.** It named
  `preferences.el`, which dotfiles does not have (it has `bills-preferences.el`).
  `preferences.el` is the file vendored into each container project's `.emacs.d/`. Those
  were fixed by the fleet sweep, github.com/billsix/runClaudeInContainer
  `tasks/archive/2026/12/04/emacs-lexical-binding-cookies-fleet.md`. This config raised
  the same warning for its own files.
- **Behavior unchanged:** a read of all 170 lines found one `let*` (in `python-mode.el`,
  `toggle-camelcase-underscores`), and it binds only its own locals. Everything else is
  top-level `setq`, `add-hook` with named functions, `define-key`, `use-package` and
  `custom-set-*`, which behave the same under lexical binding.
- **Checks:** reproduced the warning in Emacs 31.1 with `emacs -Q --batch` on a file
  without the cookie, and saw it go away with the cookie.
  `tools/check_lexical_binding_cookie.sh` (github.com/billsix/runClaudeInContainer)
  reported "checked 6 files" with no MISSING line. `helm.el` is byte-identical to the
  fleet's converted copies.
- **Not checked:** a real start of the host Emacs. The next host start should show no
  `*Warnings*` entry for these files.

## Decisions

- The fleet's vendored files got their own task (William Emerison Six
  <billsix@gmail.com>, 2026-12-04: "also make a task to fix the preferences reference").
- The cookie goes on its own line, even above an existing first-line comment, so
  `helm.el` stays byte-identical to the fleet copies.
