;;; init.el  -*- lexical-binding: t; -*-

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;; config variables

;; activate to debug on error
;;(toggle-debug-on-error t)

(setq jtx/emacs-config-folder "~/Projects/arch-config/.config/emacs")
(setq jtx/dotfiles-folder "~/Projects/arch-config")
(setq jtx/notes-folder "/mnt/data/Nextcloud/Notes")
(setq ffm/filofem-folder "~/Projects/filofem")
(setq jtx/agenda-file "/home/jotix/workspace/notes/agenda.org")
(setq vc-follow-symlinks t); Emacs will automatically follow symbolic links  without prompting.
(setq jtx-font-size 110)
(setq gc-cons-threshold most-positive-fixnum) ; Temporarily disable during startup

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; Make dired open in the same window when using RET or ^
(eval-after-load "dired"
  '(progn
     (define-key dired-mode-map (kbd "RET") 'dired-find-alternate-file) ; was dired-advertised-find-file
     (define-key dired-mode-map (kbd "^") #'(lambda () (interactive) (find-alternate-file "..")))))  ; was dired-up-directory

(put 'dired-find-alternate-file 'disabled nil) ; disables warning
(setq dired-listing-switches "--group-directories-first -alh")

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; control z map
(defvar-keymap jtx/control-z-map
  :doc "jotix custom shortcut keymap.")

(keymap-global-set "C-z" jtx/control-z-map)

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; modules
(defun load-emacs-module(file)
  (load-file (concat "/home/jotix/.config/emacs/" file)))

(load-emacs-module "base.el")
(load-emacs-module "packages.el")
(load-emacs-module "ui.el")
(load-emacs-module "jtx-org.el")
(load-emacs-module "keybindings.el")
;;(load-emacs-module "jtx-modal-mode.el")
(load-emacs-module "custom-functions.el")
(load-emacs-module "filofem.el")
(load-emacs-module "jtx-eshell.el")

;; programming
(require 'eglot)
;;(python-mode eglot-ensure) ; Add major modes as needed
(setq eglot-send-changes-idle-time 0.5)

