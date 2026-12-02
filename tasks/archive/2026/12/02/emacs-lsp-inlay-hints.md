# Emacs: show parameter names with LSP inlay hints

**Created:** 2026-12-02 (William Emerison Six <billsix@gmail.com>). **Done:**
2026-12-02.

## Outcome

Following the cross-project Emacs contract (github.com/billsix/runClaudeInContainer
`tasks/reference/emacs-container-contract.md`, the language block; fan-out record:
github.com/billsix/runClaudeInContainer `tasks/emacs-lsp-inlay-hints-per-project.md`),
each lsp-mode config below now sets `lsp-inlay-hint-enable` and
`lsp-rust-analyzer-display-parameter-hints`, so a call site shows each argument's
parameter name where the language server sends inlay hints (clangd and rust-analyzer do;
npm `pyright` does not):

- `.emacs.d/c++-mode.el`

The lines were inserted by runClaudeInContainer's
`tasks/adhoc/emacs-lsp-inlay-hints-per-project/add_inlay_hint_lines.py`, and each file
was checked to still parse (`check-parens` in batch Emacs). This is the host Emacs
config (not baked into an image); it takes effect the next time Emacs starts with it.
