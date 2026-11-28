;; -*- lexical-binding: t; -*-

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;	  
;;; base.el

(defalias 'yes-or-no-p 'y-or-n-p)

;;; hl-line-mode

(when window-system (global-hl-line-mode 0))
(global-hl-line-mode 0)
;; ;; disable hl-line in terminal modes
;; (dolist (mode '(term-mode-hook
;; 		shell-mode-hook
;; 		eshell-mode-hook
;; 		vterm-mode-hook
;; 		dired-mode-hook))
;;   (add-hook mode #'(lambda () (setq-local global-hl-line-mode nil))))

;; prettify symbols
(when window-system (global-prettify-symbols-mode t))

;; backup/auto-save
(setq make-backup-files nil)
(setq auto-save-default nil)

;; electric-pair
(setq electric-pair-pairs
      '((?\( . ?\))
        (?\[ . ?\])
        (?\{ . ?\})
        (?\" . ?\")))

(setq electric-pair-preserve-balance nil)
(electric-pair-mode t)

;; file history
;; recent files
(recentf-mode 1)

;; history 
(setq history-lenght 25)
(savehist-mode 1)

;; remember and restore the last cursor location
(save-place-mode 1)

;; other files/buffers

;; move customization variables to a separate file and load it
(setq custom-file (locate-user-emacs-file "custom-vars.el"))
(load custom-file 'noerror 'nomessage)

;; revert buffers when underlying file has changed
(global-auto-revert-mode 1)

;; revert dired and other buffers
(setq global-auto-revert-non-file-buffers t)

;; undo-history files location
(setq undo-tree-history-directory-alist '(("." . "~/.config/emacs/undo")))

;; avoid confirmation for closinbg a buffer with a running process 
(setq kill-buffer-query-functions (delq 'process-kill-buffer-query-function kill-buffer-query-functions))

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; indentation/scrolling
;; Disable tabs entirely and use spaces for indentation
(setq-default indent-tabs-mode nil)

;; Set the default indentation width (change 4 to your preference)
(setq-default tab-width 4)

(setq scroll-step 1)
(setq scroll-conservatively 10000)
(edt-set-scroll-margins "20%" "25%")
(setq scroll-margin 8)

;; enable command upcase-region
;;(enable-command 'upcase-region)
(put 'upcase-region 'disabled nil)

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; speedbar
(setq speedbar-use-images nil)

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; dired
(put 'dired-find-alternate-file 'disabled nil) ; disables warning
(setq dired-listing-switches "--group-directories-first -alh")

;; Enable whitespace mode globally
(setq whitespace-style '(face tabs tab-mark))
(global-whitespace-mode 1)

;; hungry delete alternatuve
(setq backward-delete-char-untabify-method 'all)
