# A comment above every regular expression

**Completed:** 2026-12-22, on branch `regex-comments-2026-12-22` (William Emerison Six
<billsix@gmail.com>, 2026-12-22: approved the fan-out,
`tasks/archive/2026/12/22/comment-above-every-regex-fan-out.md` in
github.com/billsix/runClaudeInContainer).

## What was done

Every regular expression in this repository's own code got a plain-words comment above
it, per "A regular expression gets a comment above it" in
github.com/billsix/runClaudeInContainer `tasks/reference/code-style-conventions.md`.
`tasks/adhoc/comment-above-every-regex/discover.sh` (the fan-out's discovery script,
plus `--extended-regexp` and the C, JavaScript and Emacs Lisp idioms) listed one site in
`data/regex-sites.txt`; 2 comments were added. The script and its list were removed when
this task was archived; they are in the work commit.

- The one discovered site, `re-search-forward "_"` in `.emacs.d/python-mode.el`, got a
  comment; so did the `replace-regexp` two lines below it, which the discovery pattern
  does not list (it knows `replace-regexp-in-string` only).
- Nothing was excluded beyond the fan-out's standing exclusions (`elpa/`, Markdown,
  `tasks/archive/`).

## Verification

`emacs --batch -l .emacs.d/python-mode.el` loads the file without error.
