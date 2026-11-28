;;; -*- lexical-binding: t; -*-

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; ui.el

;; line numbers
(column-number-mode)
(global-display-line-numbers-mode t)
(global-visual-line-mode t)

(setq-default display-line-numbers-type 'relative)

;; disable line numbers in some modes
(dolist (mode '(org-mode-hook
                term-mode-hook
                shell-mode-hook
                eshell-mode-hook
                vterm-mode-hook
                markdown-mode-hook
                dired-mode-hook))
  (add-hook mode #'(lambda () (display-line-numbers-mode 0))))

;; interface changes
(setq inhibit-startup-message t)
(scroll-bar-mode -1)
(tool-bar-mode -1)
(tooltip-mode -1)
(set-fringe-mode 10)
(menu-bar-mode -1)
(setq display-time-format "%d %b - %H:%M")
(setq display-time-day-and-date t)
(display-time-mode 1)

;; set up the visible bell
(setq visible-bell t)

;; fix fullscreen don't cover all space
(setq frame-resize-pixelwise t)

;; font
(add-to-list 'default-frame-alist '(font . "Iosevka-11"))

;; initial size
(add-to-list 'default-frame-alist '(width . 236))
(add-to-list 'default-frame-alist '(height . 50))

;; theme
;;(load-theme 'modus-vivendi-tinted t)

(use-package ef-themes
  :config
  (load-theme 'ef-dream t))

