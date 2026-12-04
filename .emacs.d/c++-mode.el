;; -*- lexical-binding: t; -*-
;; https://emacs-lsp.github.io/lsp-mode/tutorials/CPP-guide/


(which-key-mode)
(add-hook 'c-mode-hook 'lsp)

;; Show parameter names (and other inlay hints) at call sites.
(setq lsp-inlay-hint-enable t)
;; rust-analyzer: lsp-mode sends parameterHints false unless this is set.
(setq lsp-rust-analyzer-display-parameter-hints t)
(add-hook 'c++-mode-hook 'lsp)

(setq gc-cons-threshold (* 100 1024 1024)
      read-process-output-max (* 1024 1024)
      treemacs-space-between-root-nodes nil
      company-idle-delay 0.0
      company-minimum-prefix-length 1
      lsp-idle-delay 0.1)  ;; clangd is fast

(with-eval-after-load 'lsp-mode
  (add-hook 'lsp-mode-hook #'lsp-enable-which-key-integration)
  (require 'dap-cpptools)
  (yas-global-mode))
