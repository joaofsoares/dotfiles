;; -*- lexical-binding: t; -*-

(require 'package)

(add-to-list 'package-archives '("melpa" . "https://melpa.org/packages/"))
(add-to-list 'package-archives '("gnu" . "https://elpa.gnu.org/packages/"))
(add-to-list 'package-archives '("nongnu" . "https://elpa.nongnu.org/nongnu/"))
(add-to-list 'package-archives '("melpa-stable" . "https://stable.melpa.org/packages/"))
(package-initialize)

(setq package-install-upgrade-built-in t)

(use-package exec-path-from-shell
  :config
  (exec-path-from-shell-initialize))

;;; I prefer cmd key for meta
(setq mac-command-key-is-meta t
      mac-command-modifier 'meta)

(move-text-default-bindings)

(setq gc-cons-threshold 50000000)

(setq-default show-trailing-whitespace t)
(setq auto-save-interval 5000)

(tool-bar-mode 0)
(menu-bar-mode 0)
(scroll-bar-mode 0)
(column-number-mode 1)
(show-paren-mode 1)

;; garbage collector
(setq gc-cons-threshold 100000000)

;; setup font
(set-face-attribute 'default nil :font "Hack Nerd Font Mono-16" )
(set-frame-font "Hack Nerd Font Mono-16" nil t)

;; setup no indent tabs
(setq-default indent-tabs-mode nil)

;; insert new line in the end of the file
(setq require-final-newline 1)

;; removing startup screen and messages
(setq inhibit-startup-message t)
(setq initial-scratch-message nil)

;; start the initial frame maximized
(add-to-list 'initial-frame-alist '(fullscreen . maximized))

;; start every frame maximized
(add-to-list 'default-frame-alist '(fullscreen . maximized))

;; set width ruler
(setq-default display-fill-column-indicator-column 79)
(global-display-fill-column-indicator-mode)

;; line numbers setup
(setq column-number-mode 1)
(setq display-line-numbers-type 'relative)
(global-display-line-numbers-mode)

;; do not create backup files
(setq make-backup-files nil)

;; set auto refresh
(setq auto-revert-mode t)

;; refresh files automatically
(global-auto-revert-mode t)

;; remove whitepaces after save for any file
(add-hook 'after-save-hook 'delete-trailing-whitespace)

;; consult setup
(require 'consult)

;; orderless setup
(use-package orderless
  :ensure t
  :custom
  (completion-styles '(orderless basic))
  (completion-category-overrides '((file (styles basic partial-completion)))))

(require 'company)
(global-company-mode)

;; org-mode
(require 'org)
(org-mode)

;; electric pair mode
(electric-pair-mode)

;; yasnippet
(require 'yasnippet)
(yas-global-mode 1)

;; load material theme
;;(load-theme 'material t)

;; (require 'modus-themes)
;; load modus theme vivendi
;; (load-theme 'modus-vivendi t)
;; load modus theme operandi
;; (load-theme 'modus-operandi t)

;; paredit
(enable-paredit-mode)

;; whitespaces setup
(setq-default whitespace-style '(face spaces empty tabs trailing space-mark tab-mark))
(global-whitespace-mode)

;; evil mode setup
(require 'evil)
(evil-mode 1)

;; shortcuts
(define-key evil-normal-state-map (kbd "C-u") 'evil-scroll-up)
(define-key evil-visual-state-map (kbd "C-u") 'evil-scroll-up)

(define-key evil-normal-state-map (kbd "C-e") 'move-end-of-line)
(define-key evil-visual-state-map (kbd "C-e") 'move-end-of-line)
(define-key evil-insert-state-map (kbd "C-e") 'move-end-of-line)
(define-key evil-insert-state-map (kbd "C-a") 'move-beginning-of-line)

(define-key evil-normal-state-map (kbd "C-S-j") (kbd ":m +1"))
(define-key evil-normal-state-map (kbd "C-S-k") (kbd ":m -2"))

;;(define-key evil-normal-state-map (kbd "<SPC>ff") 'find-file)
(define-key evil-normal-state-map (kbd "<SPC>k") 'kill-buffer)
(define-key evil-normal-state-map (kbd "<SPC>b") 'switch-to-buffer)
(define-key evil-normal-state-map (kbd "<SPC>ff") 'consult-find)
(define-key evil-normal-state-map (kbd "<SPC>fs") 'consult-ripgrep)
(define-key evil-visual-state-map (kbd "<SPC>c") 'evil-yank)

;; shortcut for jj
(require 'general)
(general-evil-setup)
(general-imap "j"
  (general-key-dispatch 'self-insert-command
    :timeout 0.25
    "j" 'evil-normal-state))

;; evil-goggles
(require 'evil-goggles)
(evil-goggles-mode 1)

;; magit
;; https://docs.magit.vc/magit-refcard.pdf
(require 'magit)

;; Enable Vertico.
(require 'vertico)
(vertico-mode t)

;; go setup
;; (use-package go-mode
;;   :ensure t
;;   :mode "\\.go\\'"
;;   :hook ((go-mode . eglot-ensure)
;;          (go-mode . (lambda ()
;;                       (add-hook 'before-save-hook
;;                                 #'eglot-format-buffer
;;                                 nil t)))))

(require 'eglot)

(add-to-list 'eglot-server-programs
             '((c-mode c++-mode) . ("clangd")))

(add-hook 'c-mode-hook #'eglot-ensure)
(add-hook 'c++-mode-hook #'eglot-ensure)

;; Format C/C++ files on save
(add-hook 'c-mode-hook
          (lambda ()
            (add-hook 'before-save-hook #'eglot-format-buffer nil t)))

(add-hook 'c++-mode-hook
          (lambda ()
            (add-hook 'before-save-hook #'eglot-format-buffer nil t)))

;; zig setup
;; (use-package zig-mode
;;   :ensure t
;;   :hook (zig-mode . eglot-ensure)
;;   :config (add-to-list 'eglot-server-programs
;;                        '(zig-mode . ("/opt/homebrew/bin/zls")))
;;  :mode "\\.zig\\'")

;; odin setup
;;(package-vc-install '(odin-mode :url "https://github.com/mattt-b/odin-mode.git"))
;; (use-package odin-mode
;;   :mode "\\.odin\\'"
;;   :hook
;;   ((odin-mode . eglot-ensure)
;;    (odin-mode . (lambda ()
;;                   (add-hook 'before-save-hook
;;                             #'eglot-format-buffer
;;                             nil t))))
;;   :config
;;   (add-to-list 'eglot-server-programs
;;               '(odin-mode . ("/opt/homebrew/bin/ols"))))

;; rust setup
;;(use-package rust-mode
;;  :ensure t
;;  :mode "\\.rs\\'"
;;  :hook (rust-mode . eglot-ensure))

;; (setq rust-format-on-save t)

(add-hook 'compilation-filter-hook #'ansi-color-compilation-filter)

(setq select-enable-clipboard t)

(load-theme 'gruvbox-dark-medium t)
;;(load-theme 'gruvbox-light-medium t)

(use-package evil-commentary
  :ensure t
  :after evil
  :config
  (evil-commentary-mode 1))

;; (setq-local comment-start "// "
;;            comment-end "")

;; c setup
(add-hook 'c-mode-hook #'eglot-ensure)
(add-hook 'c-ts-mode-hook #'eglot-ensude)

(defun my-eglot-format-c-on-save ()
  (when (derive-mode-p 'c-mode 'c-ts-mode)
    (if (eglot-managed-p)
        (add-hook 'before-save-hook #'eglot-format-buffer nil t)
      (remove-hook 'before-save-hook #'eglot-format-buffer t))))

(add-hook 'eglot-managed-mode-hook #'my-eglot-format-c-on-save)

;; c++ setup
(add-hook 'c++-mode-hook #'eglot-ensure)
(add-hook 'c++-ts-mode-hook #'eglot-ensude)

(defun my-eglot-format-cpp-on-save ()
  (when (derive-mode-p 'c++-mode 'c++-ts-mode)
    (if (eglot-managed-p)
        (add-hook 'before-save-hook #'eglot-format-buffer nil t)
      (remove-hook 'before-save-hook #'eglot-format-buffer t))))

(add-hook 'eglot-managed-mode-hook #'my-eglot-format-cpp-on-save)
