;;; -*- lexical-binding: t; -*-

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; custom functions

;; kill-whole-word
(defun jtx/kill-whole-word ()
  (interactive)
  (backward-word)
  (kill-word 1))

;; mark-block-and-send-to-elpy
(defun jtx/mark-block-and-send-to-elpy ()
  (interactive)
  (org-babel-mark-block)
  (elpy-shell-send-region-or-buffer)
  (elpy-shell-switch-to-shell)
  (end-of-buffer))

;; python-execute-block-in-eshell
(defun jtx/python-execute-block-in-eshell ()
  (interactive)
  (org-babel-mark-block)
  (jtx/save-marked-text-to-file "~/.tmp/aux.py")
  (jtx/send-command-to-eshell "python3 ~/.tmp/aux.py"))

;; font size functions
(defun jtx/enlarge-all-fonts ()
  (interactive)
  (let ((old-face-attribute (face-attribute 'default :height)))
    (set-face-attribute 'default nil :height (+ old-face-attribute 20))))

(defun jtx/shrink-all-fonts ()
  (interactive)
  (let ((old-face-attribute (face-attribute 'default :height)))
    (set-face-attribute 'default nil :height (- old-face-attribute 20))))

;; save-marked-text-to-file
(defun jtx/save-marked-text-to-file (file)
  "Save the marked text to a file."
  (interactive "FEnter file name: ")
  (if (use-region-p)
      (let ((text (buffer-substring-no-properties (region-beginning) (region-end))))
        (with-temp-file file
          (insert text)))
    (message "No text is currently marked."))
  (deactivate-mark))

;; send-command-to-eshell
(defun jtx/send-command-to-eshell (command)
  "Send a command to the active Eshell buffer."
  (interactive "sEnter a command: ")
  (if (eq (get-buffer "*eshell*") nil)
      (eshell))
  (with-current-buffer "*eshell*"
    (eshell-return-to-prompt)
    (insert command)
    (eshell-send-input)
    (switch-to-buffer "*eshell*")))

;; print selection
(defun ffm/print-selection ()
  "Print the selection to /dev/usb/lp0"
  (interactive)
  (when (region-active-p)
    (let ((selected-text (buffer-substring (region-beginning) (region-end))))
      (with-temp-file printer
	(insert (concat esc-double-size selected-text "\n\n"))))))

;; duplicate line
(defun jtx/duplicate-line ()
  (interactive)
    (beginning-of-visual-line)
    (kill-line)
    (yank)
    (open-line 1)
    (next-line 1)
    (yank))

;; reload-config
(defun jtx/reload-config()
  (interactive)
  (load-file user-init-file))

(defun jtx/insert-comment-separator ()
  (interactive)
  (insert (make-string 80 ?\;)))

(defun jtx/switch-theme (theme)
  "Disable all active themes before loading the new THEME."
  (interactive
   (list (intern
          (completing-read "Load custom theme: "
                           (mapcar #'symbol-name (custom-available-themes))))))
  (dolist (active-theme custom-enabled-themes)
    (disable-theme active-theme))
  (load-theme theme t))
