(require 'cl-lib)

(defun kill-all-buffers ()
  (interactive)
  (dolist (buffer (buffer-list))
    (kill-buffer buffer)))

;; (defun locate-file (name &optional directory)
;;   (interactive "sPattern to locate: ")
;;   (interactive "pDirectory: ")
;;   (if (not directory)
;;       (setq directory (file-name-directory (buffer-file-name))))
;;   (let ((already-searched (list))
;;         (to-search (directory-files directory t)))
;;     (loop with file = (pop to-search)
;;           while file
;;           if (and (not (file-directory-p file))
;;                   (string-match name file)) collect file
;;           if (file-directory-p file) do (nconc to-search (directory-files file)))))
(defun url-decode-region (start end)
  "Replace a region with the same contents, only URL decoded."
  (interactive "r")
  (let ((text (url-unhex-string (buffer-substring start end))))
    (delete-region start end)
    (insert text)))
