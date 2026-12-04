# Add `lexical-binding` cookies to the Emacs config

**Status:** proposed — needs go-ahead

**Priority:** 3 (a warning buffer pops up at every Emacs start; the fix is small)

**Difficulty:** 1 (one first line in each of 6 files; nothing in them depends on dynamic
binding)

**Created:** 2026-12-04 (William Emerison Six <billsix@gmail.com>: "please research and
make a task to fix it for dotfiles", about three `Missing ‘lexical-binding’ cookie`
warnings for `init.el`, `helm.el` and `preferences.el`).

## BLUF

Emacs 31.1 warns when it loads an Emacs Lisp file whose first line has no
`lexical-binding` cookie. None of the 6 files in `.emacs.d/` has one. This task adds
`-*- lexical-binding: t; -*-` to the first line of each. Done means Emacs starts with no
`Missing ‘lexical-binding’ cookie` warning and the config behaves as before.

## Context

- **Why the warning is new:** Emacs 31.1 NEWS, "Lexical binding" section: "Loading a
  file displays a warning if there is no 'lexical-binding' cookie." Fedora 45 ships
  Emacs 31.1. `load-file` reads each file through `load`, so all three `load-file` calls
  in `.emacs.d/init.el` trigger the warning, and so does `init.el` itself. The warning
  text matches what the maintainer pasted.
- **Reproduced in the sandbox (Emacs 31.1, `emacs -Q --batch`):** loading a one-line
  `(setq x 1)` file with `load-file` gives the exact warning. The same file with
  `;;; b.el --- test  -*- lexical-binding: t; -*-` as its first line gives none.
- **The files** (all in `.emacs.d/`, none has a cookie):
  - `init.el` and `bills-preferences.el` load at every start.
  - `helm.el` also loads at every start, and is byte-identical to the `helm.el` vendored
    in each container project (see the cross-repo note below).
  - `c++-mode.el`, `python-mode.el` and `install-melpa-packages.el` load only when their
    commented-out `load-file` lines in `init.el` are evaluated by hand. They warn too
    when that happens.
- **Is it safe to switch these files to lexical binding? Yes, from a read of all 170
  lines.** What changes is how `let` and `lambda` bind variables that have not been
  declared with `defvar`. The only `let*` is in `python-mode.el`
  (`toggle-camelcase-underscores`), and it binds only its own locals (`bounds`, `start`,
  `end`, `currently-using-underscores-p`), so it behaves the same either way. Everything
  else is top-level `setq`, `add-hook`, `define-key`, `use-package` and `custom-set-*`.
  A top-level `setq` of a variable that is not declared yet still sets the global value
  under lexical binding. Every hook added is a named symbol, so there are no closures.
- **Where the pasted warning came from:** it names `preferences.el`, but dotfiles has
  `bills-preferences.el` and no `preferences.el`. `preferences.el` is the file vendored
  into each container project's `.emacs.d/`, per the emacs-container-contract reference
  doc in github.com/billsix/runClaudeInContainer
  (`tasks/reference/emacs-container-contract.md`, "init.el — invariant order"). So the
  pasted warnings came from a project container's Emacs, not from the host config in
  this repository. The host config warns the same way for its own files, though.

## Plan

1. Make this the first line of each of the 6 files, keeping any existing first-line
   comment's text after the filename:
   `;;; <name>.el --- <one-line description>  -*- lexical-binding: t; -*-` (the
   `;;; file --- summary` header is what `M-x elisp-enable-lexical-binding` and
   `checkdoc` expect). `init.el` starts with a blank line now, so drop it. `helm.el`
   keeps its "sample
   `helm' configuration" comment on line 2. Line 1 stays unique to each file, so the rest of `helm.el\`
   still matches the fleet copies.
2. Verify in the sandbox: `emacs -Q --batch` with `load-file` on each file that loads
   without packages, or at least checking that its first line parses as a cookie
   (`(with-temp-buffer (insert-file-contents f) (hack-local-variables) lexical-binding)`
   should give `t`). The files that need `helm`, `company` or `lsp` can only be checked
   that way here.
3. Host check (only the maintainer can run it): start Emacs on the host. `*Warnings*`
   should not list any of these files, and helm, line numbers and the theme should
   behave as before.
4. Stage the 6 files and this task's done-record rewrite.

## Cross-repo note (out of scope here; recorded so it is not lost)

The same warning fires for each container project's vendored `.emacs.d/init.el`,
`helm.el` and `preferences.el`. The contract keeps `helm.el` and `preferences.el`
byte-identical across projects, so fixing them is a fleet sweep plus a contract-doc
update, and each project's image needs a rebuild afterwards (the files are baked in with
`COPY`). A 2026-12-04 scan of tracked `.emacs.d/*.el` files in the maintainer's local
checkouts found 462 files with no cookie in 13 repositories: billsEmacsConfigs has 260
(its 20 language folders), hanoi 45, multivariate-math 21, geometricalgebra and
Programming3DComputerGraphics 20 each, texExpToPng, spimulator, gltron, apue and Craft
15 each, smalltalk 11, dotfiles 6 and runClaudeInContainer 4. That is
github.com/billsix/runClaudeInContainer `tasks/emacs-lexical-binding-cookies-fleet.md`.
Once its first line changes, dotfiles' `helm.el` should stay byte-identical to the fleet
copy.

## Decisions

- The fleet's vendored `.emacs.d` files get their own task (William Emerison Six
  <billsix@gmail.com>, 2026-12-04: "also make a task to fix the preferences reference"):
  github.com/billsix/runClaudeInContainer
  `tasks/emacs-lexical-binding-cookies-fleet.md`. This task fixes only the host config,
  using the first line of `helm.el` that the fleet task writes into the contract.
