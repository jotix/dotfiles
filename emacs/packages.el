;;; -*- lexical-binding: t; -*-

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; packages

;; initialize repos

(require 'package)

(setq package-archives '(("melpa" . "https://melpa.org/packages/")
                         ("org"   . "https://orgmode.org/elpa/")
                         ("elpa"  . "https://elpa.gnu.org/packages/")))

(package-initialize)
(unless package-archive-contents
  (package-refresh-contents))

(require 'use-package)
(setq use-package-always-ensure t)

;; minibuffer (vertico, vertico-posframe, marginalia, consult & orderless)
(use-package vertico
  :custom
  (vertico-cycle t)
  (vertico-resize nil)
  :init
  (vertico-mode))

(use-package marginalia
  :init
  (marginalia-mode))

(use-package consult
  :bind (("C-s" . consult-line)
         ("C-x b" . consult-buffer)))

(use-package orderless
  :custom
  (completion-styles '(orderless basic)))

;; dashboard
;; (use-package dashboard
;;   :defer t
;;   :config
;;   (dashboard-setup-startup-hook)
;;   (setq dashboard-display-icons-p t) 
;;   (setq dashboard-icon-type 'nerd-icons))

;; rainbow-delimiters
(use-package rainbow-delimiters)

;; which-key
(use-package which-key
  :config
  (which-key-mode 1)
  (setq which-key-idle-delay 0.3))

;; sudo-edit
(use-package sudo-edit)

;; magit
(use-package magit
  :config

  (defun my/magit-kill-buffers ()
    "Restore window configuration and kill all Magit buffers."
    (interactive)
    (let ((buffers (magit-mode-get-buffers)))
      (magit-restore-window-configuration)
      (mapc #'kill-buffer buffers)))
  
  (with-eval-after-load 'magit
    (define-key magit-status-mode-map (kbd "q") #'my/magit-kill-buffers)))

;; dash
;; contains -map function used in filofem-mode
(use-package dash)

;; multiple-cursors
(use-package multiple-cursors
  :bind
  ("H-m" . mc/edit-lines)
  :config
  (setq mc/always-run-for-all t))

;; corfu
(use-package corfu
  :ensure t
  :hook
  (prog-mode . corfu-mode)
  ;; Optional customizations
  :custom
  (corfu-auto t)                 ;; Enable auto-completion
  (corfu-auto-prefix 2)          ;; Minimum characters before popup appears
  :bind
  ;; 2. Remove RET (Enter) from corfu-map so it defaults back to inserting a newline
  (:map corfu-map
        ("RET" . nil)))

(use-package undo-tree
  :config
  (global-undo-tree-mode 1))

(use-package speedbar
  :config
  (setq speedbar-use-images nil)
  (setq speedbar-prefer-window t)
  (setq speedbar-show-unknown-files t)
  (setq speedbar-directory-unshown-regexp "^$")
  (setq speedbar-window-default-width 48)
  (setq speedbar-window-max-width 48))

(use-package vterm
  :custom
  (vterm-shell "/usr/bin/nu")
  :config
  (keymap-unset vterm-mode-map "C-z"))

(use-package csv-mode
  :hook
  (csv-mode . csv-align-mode))

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; programming

(use-package python-mode)

(use-package qml-mode)

(add-hook 'prog-mode-hook 'rainbow-delimiters-mode)

;; nushell mode
;; Installation
;; Build tree-sitter-nu
;;     Run treesit-install-language-grammar
;;     Select "nu"
;;     Use URL https://github.com/nushell/tree-sitter-nu
;;     Pick "src"
(use-package nu-ts-mode)

;; If tree-sitter-kdl isn't installed automatically when open a KDL file, you may need to run
;; M-x kdl-install-tree-sitter-grammar to manually install tree-sitter-kdl.
(use-package kdl-mode)
