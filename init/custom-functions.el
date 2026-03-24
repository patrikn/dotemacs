(defun bury-this-buffer ()
  "Buries the current buffer."
  (interactive)
  (if (and buffer-file-name
	   (buffer-modified-p)
	   (y-or-n-p (format "Save buffer %s?"
			     (buffer-name (current-buffer)))))
      (save-buffer))
  (bury-buffer)
  (if (not (eq (next-window) (selected-window)))
      (delete-window)))
(global-set-key "\C-cb" 'bury-this-buffer)


(defun region-delete-first-character (beginning end)
  (interactive "r")
  (save-excursion
    (goto-char beginning)
    (while (< (point) end)
      (delete-char 1)
      (decf end)
      (forward-line))))

(defun escape-markup-in-region (beginning end)
  (interactive "r")
  (save-excursion
    (goto-char beginning)
    (while (< (point) end)
      (case (char-after)
        (?< (delete-char 1)
            (insert "&lt;")
            (setq end (+ end 3)))
        (?> (delete-char 1)
            (insert "&gt;")
            (setq end (+ end 3)))
        (?& (delete-char 1)
            (insert "&amp;")
            (setq end (+ end 4)))
        (t (forward-char))))))
(defun apply-macro-to-all-buffers (&optional macro)
  (interactive)
  (or macro
      (progn
        (if (null last-kbd-macro)
            (error "No keyboard macro has been defined"))
        (setq macro last-kbd-macro)))
  (dolist (buffer (buffer-list))
    (save-excursion
      (with-current-buffer buffer
        (if (and (not buffer-read-only)
                 (not (string-equal "*" (substring (buffer-name buffer) 0 1)))
                 (y-or-n-p (concat "Apply to buffer "
                                   (buffer-name buffer) " ")))
            (apply-macro-to-region-lines (point-min) (point-max)
                                         macro))))))
(defun delete-horizontal-space-forward () ; adapted from `delete-horizontal-space'
      "*Delete all spaces and tabs after point."
      (interactive "*")
      (delete-region (point) (progn (skip-chars-forward " \t") (point))))

