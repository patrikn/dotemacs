;;; -*- Mode: emacs-lisp -*-
;; Make sure default directory is home, nt / (which is what Carbon
;; Emacs gets when started from Finder)
(if (equal default-directory "/") (setq default-directory "~/"))

(require 'gnutls)
(add-to-list 'gnutls-trustfiles "/usr/local/etc/openssl/cert.pem")

(setq create-lockfiles nil)

(require 'cl-lib)

;;Set up the load path correctly
(setq load-path (cl-union '("~/emacs/")
                          load-path))

(require 'package)
(setq package-archives '(("gnu" . "https://elpa.gnu.org/packages/")
                         ("melpa" . "https://melpa.org/packages/")))
(package-initialize)

(require 'compile)
(require 'vc)
(require 'completion)
(require 'eldoc)
(require 'clojure-mode)
(require 'uniquify)
;(require 'goto-last-change)
;(require 'go-mode-load)
;(load (expand-file-name "~/quicklisp/slime-helper.el"))
;; Replace "sbcl" with the path to your implementation

;; Configuration
(load-file "~/emacs/init/bindings.el")
(load-file "~/emacs/init/general-behaviour.el")
(load-file "~/emacs/init/modes.el")
(load-file "~/emacs/init/custom-functions.el")
(load-file "~/emacs/init/clojure.el")
(load-file "~/emacs/init/slime.el")

;; Local libraries
(load-library "tools")
