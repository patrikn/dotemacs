(setq mac-command-key-is-meta nil)
(setq special-display-regexps (remove "[ ]?\\*[hH]elp.*" special-display-regexps))

(overwrite-mode nil)

(setq default-major-mode 'text-mode)
(setq require-final-newline t)
(setq inhibit-startup-message t)

;; Show the line-number of point at the mode line
(setq line-number-mode t)
(setq column-number-mode t)
(setq max-specpdl-size 20000)
(setq max-lisp-eval-depth 10000)

;; Localization for Sweden
(setq display-time-24hr-format t)
(setq calendar-week-start-day 1)
(set-language-environment "utf-8")

;; Create *~ backup files
(setq version-control nil)
;; Back up even when there is version control
(setq vc-make-backup-files t)

;; Always blink matching parens
(setq blink-matching-paren-distance nil)

;; Don't add newlines for cursor movement
(setq next-line-add-newlines nil)

(setq delete-auto-save-files t)
(setq delete-old-versions t)


;; No clue?!?!?!
(put 'eval-expression 'disabled nil)
(put 'narrow-to-region 'disabled nil)

(setq minibuffer-max-depth nil)

(setq parse-sexp-ignore-comments t)

(mwheel-install)

(show-paren-mode 1)
(server-start)

(put 'downcase-region 'disabled nil)
(setq enable-recursive-minibuffers t)
(put 'overwrite-mode 'disabled t)

(setq font-lock-verbose nil)
(setq uniquify-buffer-name-style 'post-forward-angle-brackets)
