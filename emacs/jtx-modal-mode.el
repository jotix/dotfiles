;;; -*- lexical-binding: t; -*-

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; jtx-model-mode.el

(defvar jtx-modal-mode-map (make-sparse-keymap)
  "Keymap for `jtx-modal-mode`.")

;; This blocks standard typing (a-z, 0-9, punctuation) but keeps C- and M- shortcuts active.
(define-key jtx-modal-mode-map [remap self-insert-command] 'ignore)

(define-minor-mode jtx-modal-mode
  "A simple custom modal editing mode."
  :init-value nil
  :lighter " [MY-MODAL]"
  :keymap jtx-modal-mode-map
  
  ;; Optional: Change cursor style depending on state
  (if jtx-modal-mode
      (setq cursor-type 'box)
    (setq cursor-type 'bar)))

;; Bind a key to toggle modal mode globally (e.g., ESC)

;; 1. Define the globalized version
(define-globalized-minor-mode global-jtx-modal-mode jtx-modal-mode
  (lambda () (jtx-modal-mode 1)))

;; 2. Activate it
(global-jtx-modal-mode 1)

;; keymap normal mode
(define-key jtx-modal-mode-map (kbd "d") #'delete-forward-char)
(define-key jtx-modal-mode-map (kbd "j") #'next-line)
(define-key jtx-modal-mode-map (kbd "k") #'previous-line)
(define-key jtx-modal-mode-map (kbd "h") #'left-char)
(define-key jtx-modal-mode-map (kbd "l") #'right-char)
(define-key jtx-modal-mode-map (kbd "p") #'yank)
(define-key jtx-modal-mode-map (kbd "u") #'undo-tree-undo)
(define-key jtx-modal-mode-map (kbd "U") #'undo-tree-redo)
(define-key jtx-modal-mode-map (kbd "y") #'kill-ring-save)
(define-key jtx-modal-mode-map (kbd "x") #'kill-region)
(define-key jtx-modal-mode-map (kbd "w") #'right-word)
(define-key jtx-modal-mode-map (kbd "/") #'consult-line)

;; disable in the minibuffer
(add-hook 'minibuffer-setup-hook #'disable-jtx-modal-mode)

;; Disable in standard Emacs shells and REPLs
(add-hook 'shell-mode-hook #'disable-jtx-modal-mode)
(add-hook 'eshell-mode-hook #'disable-jtx-modal-mode)
(add-hook 'comint-mode-hook #'disable-jtx-modal-mode)

;; Disable in terminal emulators
(add-hook 'term-mode-hook #'disable-jtx-modal-mode)
(add-hook 'vterm-mode-hook #'disable-jtx-modal-mode)

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; custom functions

(defun jtx/disable-modal-mode ()
  (interactive)
  (jtx-modal-mode -1))
(define-key jtx-modal-mode-map (kbd "i") #'jtx/disable-modal-mode)

(defun jtx/insert-line-before()
  (interactive)
  (beginning-of-visual-line)
  (open-line 1)
  (jtx-modal-mode -1))
(define-key jtx-modal-mode-map (kbd "O") #'jtx/insert-line-before)

(defun jtx/insert-line-after()
  (interactive)
  (end-of-visual-line)
  (newline)
  (jtx-modal-mode -1))
(define-key jtx-modal-mode-map (kbd "o") #'jtx/insert-line-after)

(defun jtx/paste ()
  (interactive)
  (end-of-visual-line)
  (newline)
  (yank))
(define-key jtx-modal-mode-map (kbd "p") #'jtx/paste)

(defun jtx/replace-char()
  (interactive)
  (delete-forward-char 1)
  (jtx-modal-mode -1))
(define-key jtx-modal-mode-map (kbd "r") #'jtx/replace-char)

(defun jtx/select-current-line (arg)
  (interactive "p")
  (when (not (use-region-p))
    (forward-line 0)
    (set-mark-command nil))
  (forward-line arg))
(define-key jtx-modal-mode-map (kbd "V") #'jtx/select-current-line)

(define-key jtx-modal-mode-map (kbd "v") #'rectangle-mark-mode)

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; leader key

(define-key jtx-modal-mode-map (kbd "SPC b") #'consult-buffer)
(define-key jtx-modal-mode-map (kbd "SPC u") #'undo-tree-visualize)
(define-key jtx-modal-mode-map (kbd "SPC m") #'magit)
(define-key jtx-modal-mode-map (kbd "SPC ;") #'comment-region)
(define-key jtx-modal-mode-map (kbd "SPC l") #'duplicate-line)

(defun jtx/open-emacs-config-file()
  (interactive)
  (find-file jtx/emacs-config-file))
(define-key jtx-modal-mode-map (kbd "SPC c c") #'jtx/open-emacs-config-file)

(defun jtx/kill-current-buffer()
  (interactive)
  (kill-buffer (current-buffer)))
(define-key jtx-modal-mode-map (kbd "SPC k") #'jtx/kill-current-buffer)

(defun jtx/open-dotfiles-directory()
  (interactive)
  (dired jtx/dotfiles-folder))
(define-key jtx-modal-mode-map (kbd "SPC c d") #'jtx/open-dotfiles-directory)

(defun jtx/open-dired-in-current-directory()
  (interactive)
  (dired "."))
(define-key jtx-modal-mode-map (kbd "SPC d") #'jtx/open-dired-in-current-directory)

(defun jtx/escape()
  (interactive)
  (if jtx-modal-mode
      (keyboard-escape-quit)
    (jtx-modal-mode)))
(global-set-key (kbd "<escape>") #'jtx/escape)

(defun disable-jtx-modal-mode ()
  "Turn off jtx-modal-mode in this buffer."
  (jtx-modal-mode -1))

(defun jtx/select-current-word ()
  "Visually select the word under the cursor."
  (interactive)
  (let ((bounds (bounds-of-thing-at-point 'word)))
    (if bounds
        (progn
          (goto-char (cdr bounds))
          (push-mark (car bounds) t t))
      (user-error "No word found at point"))))
(define-key jtx-modal-mode-map (kbd "W") #'jtx/select-current-word)
