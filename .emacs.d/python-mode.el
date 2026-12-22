;; -*- lexical-binding: t; -*-

;;; because I can't remember to use camelcase in python
(defun toggle-camelcase-underscores ()
  "Toggle between camelcase and underscore notation for the symbol at point."
  (interactive)
  (save-excursion
    (let* ((bounds (bounds-of-thing-at-point 'symbol))
           (start (car bounds))
           (end (cdr bounds))
           ;; The symbol is in underscore notation if it holds a "_" (a one-character
           ;; pattern searched between start and end).
           (currently-using-underscores-p (progn (goto-char start)
                                                 (re-search-forward "_" end t))))
      (if currently-using-underscores-p
          (progn
            (upcase-initials-region start end)
            (replace-string "_" "" nil start end)
            (downcase-region start (1+ start)))
        ;; Each capital letter (group 1), e.g. the "C" in "camelCase", becomes "_" plus
        ;; the letter: "camel_Case", which the next line lowercases to "camel_case".
        (replace-regexp "\\([A-Z]\\)" "_\\1" nil (1+ start) end)
        (downcase-region start (cdr (bounds-of-thing-at-point 'symbol)))))))
