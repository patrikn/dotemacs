;; Redefine movement keys
(global-set-key [home] 'beginning-of-buffer)
(global-set-key [end] 'end-of-buffer)
(global-set-key [(meta left)] 'backward-sexp)
(global-set-key [(meta right)] 'forward-sexp)
;; Turn auto-fill on/off
(global-set-key "\C-cf" 'auto-fill-mode)

;; We want to be able to turn font locking on and off
;; if it's available
(global-set-key "\C-cF" 'font-lock-mode)

;; Swap RET and LF, so we get auto-indenting
(setq foo (global-key-binding "\C-m"))	; Spara bindningen på RET
(global-set-key "\C-m" (global-key-binding "\C-j")) ; Sätt RET till LF
(global-set-key "\C-j" foo)		; Sätt LF till gamla RET
(global-set-key "\C-x\C-b" 'bury-buffer)

;; patch problem with Alt Graph not autoinsert
(mapcar (function (lambda (code)
		    (global-set-key (vector code)
				    'self-insert-command)))
	'(?\A-\@
	  ?\A-\£
	  ?\A-\¤ ?\A-\$
	  ?\A-\{ ?\A-\}
	  ?\A-\[ ?\A-\]
	  ?\A-\\
	  ?\A-\~
	  ?\A-\`
	  ?\A-å ?\A-ä ?\A-ö
	  ?\A-Å ?\A-Ä ?\A-Ö
	  ?\A-\|))

(global-set-key "\C-c\c" 'compile)
(global-set-key "\C-c\C-c" 'next-error)

;; Completion
(global-set-key [C-return] 'complete)

;; Use M-g for goto-line
(global-set-key [(meta g)] 'goto-line)

(global-set-key "\C-ha" 'apropos)

(autoload 'hide-lines "hide-lines" "Hide lines based on a regexp" t)
(global-set-key "\C-ch" 'hide-lines)

(global-set-key "\C-cd" 'delete-horizontal-space-forward)
(global-set-key "\C-x\C-\\" 'goto-last-change)

(add-hook 'archive-mode-hook (lambda ()
                               (local-set-key "\C-c\C-k" 'archive-expunge)))

(global-unset-key "\C-x\C-c")
(global-set-key "\C-x\C-c\C-c" 'save-buffers-kill-terminal)

(define-key key-translation-map (kbd "M-;") (kbd "ö"))
(define-key key-translation-map (kbd "M-:") (kbd "Ö"))
(define-key key-translation-map (kbd "M-'") (kbd "ä"))
(define-key key-translation-map (kbd "M-\"") (kbd "Ä"))
(define-key key-translation-map (kbd "M-[") (kbd "å"))
(define-key key-translation-map (kbd "M-{") (kbd "Å"))

