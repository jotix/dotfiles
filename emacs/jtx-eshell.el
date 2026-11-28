;;; -*- lexical-binding: t; -*-

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; jtx-eshell.el

;; hooks
(defun my/eshell-mode-hook ()
  "Hooks for eshell-mode."
  (setq comint-prompt-read-only t)) ;; Make the prompt uneditable

(add-hook 'eshell-mode-hook #'(lambda ()
                                (setenv "TERM" "xterm-256color")
                                (setq-local scroll-margin 0)
                                (my/eshell-mode-hook)))

;; git-root
(defun git-root (&optional directory)
  "Find git root in a git project.
If DIRECTORY is not given, return git root of DEFAULT-DIRECTORY.
This should correctly find git root even for worktrees placed outside of a git
    repository as well as in subdirectories in main git repository."
  (let* ((directory (expand-file-name (or directory default-directory)))
         (git-dir (locate-dominating-file directory ".git"))
         (git-file (and git-dir (expand-file-name ".git" git-dir))))
    (if (and git-file (file-directory-p git-file))
        git-dir
      (and git-file
           (with-temp-buffer
             (insert-file-contents-literally git-file)
             (when (search-forward "gitdir: " nil t)
               (let ((beg (point))
                     (end (search-forward ".git" nil t)))
                 (buffer-substring-no-properties beg (- end 4)))))))))

;; shell-file
(setq shell-file-name "bash")

;; custom-prompt
(require 'vc-git)

(defun count-matching-lines-in-string (regex multiline-string)
  "Count the number of lines in MULTILINE-STRING that match REGEX."
  (let* ((lines (split-string multiline-string "\n"))
         (matching-lines (cl-count-if (lambda (line)
                                        (string-match-p regex line))
                                      lines)))
    matching-lines))

(defun jtx/git-status ()
  (interactive)
  (let* ((branches (vc-git-branches)))
    (if (car branches)
        ;; then
        (let* ((git-branch (car branches))
               (porcelain (shell-command-to-string "git status --porcelain"))
               (cherry (shell-command-to-string "git cherry -v"))
               (porcelain-u (count-matching-lines-in-string "^\\?" porcelain))
               (porcelain-m (count-matching-lines-in-string "^ M" porcelain))
               (porcelain-a (count-matching-lines-in-string "^ A" porcelain))
               (porcelain-d (count-matching-lines-in-string "^ D" porcelain))
               (porcelain-r (count-matching-lines-in-string "^ R" porcelain))
               (esta-sucio-p (if (not (equal porcelain "")) t nil))
               (color (if esta-sucio-p "#ff0000" "#00ff00"))
               (ret (concat " " git-branch
                            (if (> porcelain-u 0) (concat " U" (number-to-string porcelain-u)))
                            (if (> porcelain-m 0) (concat " M" (number-to-string porcelain-m)))
                            (if (> porcelain-a 0) (concat " A" (number-to-string porcelain-a)))
                            (if (> porcelain-d 0) (concat " D" (number-to-string porcelain-d)))
                            (if (> porcelain-r 0) (concat " R" (number-to-string porcelain-r)))
                            (if (> (length cherry) 0) " 󰁝"))))
          (propertize ret 'face `(:foreground ,color)))
      ;; else
      nil)))

(defun eshell-prompt-function ()
  (concat
   (propertize "┌─[" 'face `(:foreground "#2aa198"))
   (propertize (user-login-name) 'face `(:foreground "#dc322f"))
   (propertize "@" 'face `(:foreground "#2aa198"))
   (propertize (system-name) 'face `(:foreground "#268bd2"))
   (propertize "]──[" 'face `(:foreground "#2aa198"))
   (propertize (format-time-string "%H:%M" (current-time)) 'face `(:foreground "#b58900"))
   (propertize "]──[" 'face `(:foreground "#2aa198"))
   (propertize (concat (eshell/pwd)) 'face `(:foreground "#93a1a1"))
   (propertize "]" 'face `(:foreground "#2aa198"))
   (if (jtx/git-status)
       (concat
        (propertize "──[" 'face `(:foreground "#2aa198"))
        (jtx/git-status)
        (propertize "]" 'face `(:foreground "#2aa198"))))
   (propertize "\n└─>" 'face `(:foreground "#2aa198"))
   (propertize (if (= (user-uid) 0) " # " " $ ") 'face `(:foreground "#2aa198"))))

(setq eshell-prompt-function 'eshell-prompt-function)

;; open & switch to eshell
;;(setq initial-buffer-choice 'eshell)
