;; Set modes that should automatially use font locking
(if window-system
    (progn
      (add-hook 'tex-mode-hook 'turn-on-font-lock)
      (add-hook 'pike-mode-hook 'turn-on-font-lock)
					;      (add-hook 'html-mode-hook 'turn-on-font-lock)
      (add-hook 'emacs-lisp-mode-hook 'turn-on-font-lock)
      (add-hook 'motl-mode-hook 'turn-on-font-lock)
      (add-hook 'c-mode-hook 'turn-on-font-lock)
      (add-hook 'objc-mode-hook 'turn-on-font-lock)
      (add-hook 'c++-mode-hook 'turn-on-font-lock)
      (add-hook 'java-mode-hook 'turn-on-font-lock)      
      (add-hook 'scheme-mode-hook 'turn-on-font-lock)))

;; Set up cc-mode
(autoload 'c++-mode "cc-mode" "C++ Editing Mode" t)
(autoload 'c-mode   "cc-mode" "C Editing Mode" t)
(autoload 'java-mode "cc-mode" "Java Editing Mode" t)

(setq auto-mode-alist
      (append '(("\\.C$"  . c++-mode)
		("\\.cc$" . c++-mode)
		("\\.hh$" . c++-mode)
		("\\.c$"  . c-mode)	; to edit C code
		("\\.h$"  . c++-mode)	; to edit C code
		("\\.java$" . java-mode) 
		("\\.jsp$" . java-mode) 
		("\\.xml$" . nxml-mode) 
		("\\.html$" . nxml-mode) 
		) auto-mode-alist))
(add-to-list 'auto-mode-alist '("\\.war\\'" . archive-mode))
(add-to-list 'auto-mode-alist '("\\.ear\\'" . archive-mode))


(add-hook 'text-mode-hook
	  (function (lambda ()
		      (setq paragraph-start "^$\\|^\\|^\\.\\|^\\&")
		      (setq paragraph-separate paragraph-start))))


;; C and relatives
(setq c-site-default-style "bsd")
(c-set-offset 'inline-open 0)
(c-set-offset 'substatement-open 0)
(c-set-offset 'topmost-intro-cont '+)
(c-set-offset 'comment-intro 0)

;; Lisp
(add-hook 'lisp-interaction-mode-hook
	  (function (lambda ()
		      (local-set-key "\M-." 'find-emacs-tag))))
(add-hook 'lisp-mode-hook
          (defun fix-lisp-indentation ()
            (setq lisp-indent-function
                  'common-lisp-indent-function)))

;; Javascript
(autoload 'js2-mode "js2-mode" nil t)
(add-to-list 'auto-mode-alist '("\\.js$" . js2-mode))
