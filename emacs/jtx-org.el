;;; -*- lexical-binding: t; -*-

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; org

;; org-auto-tangle
(use-package org-auto-tangle
  :after org
  :hook
  (org-mode . (lambda () (org-auto-tangle-mode 1))))

;; config
(setq org-agenda-start-with-log-mode t)
(setq org-log-done 'time)
(setq org-log-into-drawer t)

(setq org-agenda-files '("~/Nextcloud/Notes/agenda.org"))

(require 'org-tempo) ;;for <s TAB use
(setq org-structure-template-alist
      '(("el" . "src emacs-lisp")
        ("py" . "src python")
        ("hs" . "src haskell")
        ("c" . "src conf")
        ("s" . "src")))

;; org-bullets
;; (use-package org-bullets
;;   :hook
;;   (org-mode . (lambda () (org-bullets-mode 1))))

;;open source edit in the same windows
(setq org-src-window-setup 'current-window)

;;Set faces for heading levels
(dolist (face '((org-level-1 . 1.4)
                (org-level-2 . 1.3)
                (org-level-3 . 1.2)
                (org-level-4 . 1.1)
                (org-level-5 . 1.0)
                (org-level-6 . 1.0)
                (org-level-7 . 1.0)
                (org-level-8 . 1.0)))
  (set-face-attribute (car face) nil :height (cdr face)))

;; (org-babel-do-load-languages
;;  'org-babel-load-languages
;;  '((python . t)
;;    (shell . t)))

(setq org-confirm-babel-evaluate nil)

;; disabling the anoying org automatic indentation
(electric-indent-mode 1)
(setq org-src-tab-acts-natively t)
(setq org-edit-src-content-indentation 0)
(setq org-src-preserve-indentation nil)
(setq org-support-shift-select 1)

(defun jtx/org-present-prepare-slide (buffer-name heading)
  ;; Show only top-level headlines
  (org-overview)
  ;; Unfold the current entry
  (org-show-entry)
  ;; Show only direct subheadings of the slide but don't expand them
  (org-show-children))
