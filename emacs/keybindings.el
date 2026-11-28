;;; -*- lexical-binding: t; -*-

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; keybindings.el

;; C-z prefix
(defun jtx/open-emacs-config-folder()
  (interactive)
  (dired jtx/emacs-config-folder))

(defun jtx/open-dotfiles-folder()
  (interactive)
  (dired jtx/dotfiles-folder))

(defun jtx/open-filofem-folder()
  (interactive)
  (dired ffm/filofem-folder))

(defun jtx/open-dired-in-current-folder()
  (interactive)
  (dired "."))

(defun jtx/open-notes-folder()
  (interactive)
  (dired jtx/notes-folder))

(keymap-global-set "C-z c" #'jtx/open-emacs-config-folder)
(keymap-global-set "C-z d" #'jtx/open-dotfiles-folder)
(keymap-global-set "C-z m" #'magit)
(keymap-global-set "C-z n" #'jtx/open-notes-folder)
(keymap-global-set "C-z O" #'jtx/insert-line-before)
(keymap-global-set "C-z o" #'jtx/insert-line-after)
(keymap-global-set "C-z t" #'vterm)
(keymap-global-set "C-z s" #'speedbar-window)
(keymap-global-set "C-z ;" #'jtx/insert-comment-separator)
(keymap-global-set "C-z /" #'comment-region)
(keymap-global-set "C-z RET" #'eshell)

;; remap default keybindings
(keymap-global-set "C-x k" #'kill-current-buffer)
(keymap-global-set "<escape>" #'keyboard-escape-quit)
(keymap-global-set "C-x d" #'jtx/open-dired-in-current-folder)

;; duplicate line
(keymap-global-set "C-," #'duplicate-line)

;; Hyper vim motion
(keymap-global-set "H-h" #'left-char)
(keymap-global-set "H-j" #'next-line)
(keymap-global-set "H-k" #'previous-line)
(keymap-global-set "H-l" #'right-char)
(keymap-global-set "H-O" #'jtx/insert-line-before)
(keymap-global-set "H-o" #'jtx/insert-line-after)

(keymap-global-set "H-d" #'jtx/duplicate-line)
(keymap-global-set "H-=" #'jtx/enlarge-all-fonts)
(keymap-global-set "H--" #'jtx/shrink-all-fonts)
(keymap-global-set "H-x" #'jtx/select-current-line)

(keymap-global-set "H-," #'beginning-of-buffer)
(keymap-global-set "H-." #'end-of-buffer)
