;;; init.el --- generated from Config.org -*- lexical-binding: t; -*-
(require 'package)
(add-to-list 'package-archives '("melpa" . "https://melpa.org/packages/") t)
;; (setq package-archive-priorities
;;       '(("melpa" . 30)
;;         ("nongnu" . 20)
;;         ("gnu" . 10)))
(package-initialize)
(unless package-archive-contents
  (package-refresh-contents))

(require 'use-package)
(setq use-package-always-ensure t
      use-package-always-defer t)

(use-package no-littering
  :demand t
  :config
  (no-littering-theme-backups)
  (setq custom-file (no-littering-expand-etc-file-name "custom.el"))
  (load custom-file 'noerror 'nomessage))

(use-package org-auto-tangle
  :hook (org-mode . org-auto-tangle-mode))

(use-package emacs
  :ensure nil
  :custom
  (use-short-answers t)
  (ring-bell-function #'ignore)
  (indent-tabs-mode nil)
  (tab-always-indent 'complete)
  (text-mode-ispell-word-completion nil)
  (read-extended-command-predicate #'command-completion-default-include-p)
  (read-process-output-max (* 1024 1024))
  :init
  (load-theme 'modus-vivendi-tinted t)
  (defun my/apply-fonts (&rest _)
    "Set default, fixed-pitch, and variable-pitch font families."
    (set-face-attribute 'default nil :family "Iosevka Nerd Font" :height 120)
    (set-face-attribute 'fixed-pitch nil :family "Iosevka Nerd Font" :height 120)
    (set-face-attribute 'variable-pitch nil :family "Iosevka Aile" :height 120))

  (add-hook 'enable-theme-functions #'my/apply-fonts)
  (my/apply-fonts)
  (add-hook 'prog-mode-hook #'display-line-numbers-mode)
  (add-hook 'prog-mode-hook #'electric-pair-local-mode)
  (add-hook 'after-init-hook #'global-auto-revert-mode)
  (add-hook 'after-init-hook #'savehist-mode)
  (add-hook 'after-init-hook #'save-place-mode)
  (add-hook 'after-init-hook #'recentf-mode)
  (add-hook 'after-init-hook #'which-key-mode))

(use-package vertico
  :hook (after-init . vertico-mode))

(use-package orderless
  :custom
  (completion-styles '(orderless basic))
  (completion-category-overrides '((file (styles partial-completion))))
  (completion-pcm-leading-wildcard t))

(use-package marginalia
  :bind (:map minibuffer-local-map
              ("M-A" . marginalia-cycle))
  :hook (after-init . marginalia-mode))


(use-package embark
  :bind
  (("C-." . embark-act)         ;; pick some comfortable binding
   ("C-;" . embark-dwim)        ;; good alternative: M-.
   ("C-h B" . embark-bindings)) ;; alternative for `describe-bindings'

  :init

  ;; Optionally replace the key help with a completing-read interface
  (setq prefix-help-command #'embark-prefix-help-command)

  ;; Show the Embark target at point via Eldoc. You may adjust the
  ;; Eldoc strategy, if you want to see the documentation from
  ;; multiple providers. Beware that using this can be a little
  ;; jarring since the message shown in the minibuffer can be more
  ;; than one line, causing the modeline to move up and down:

  ;; (add-hook 'eldoc-documentation-functions #'embark-eldoc-first-target)
  ;; (setq eldoc-documentation-strategy #'eldoc-documentation-compose-eagerly)

  ;; Add Embark to the mouse context menu. Also enable `context-menu-mode'.
  ;; (context-menu-mode 1)
  ;; (add-hook 'context-menu-functions #'embark-context-menu 100)

  :config

  ;; Hide the mode line of the Embark live/completions buffers
  (add-to-list 'display-buffer-alist
               '("\\`\\*Embark Collect \\(Live\\|Completions\\)\\*"
                 nil
                 (window-parameters (mode-line-format . none)))))

;; Consult users will also want the embark-consult package.
(use-package embark-consult) ; only need to install it, embark loads it after consult if found

(use-package consult
  :bind (("C-c M-x" . consult-mode-command)
         ("C-c h" . consult-history)
         ("C-c k" . consult-kmacro)
         ("C-c m" . consult-man)
         ("C-c i" . consult-info)
         ([remap Info-search] . consult-info)
         ("C-x M-:" . consult-complex-command)
         ("C-x b" . consult-buffer)
         ("C-x 4 b" . consult-buffer-other-window)
         ("C-x 5 b" . consult-buffer-other-frame)
         ("C-x t b" . consult-buffer-other-tab)
         ("C-x r b" . consult-bookmark)
         ("C-x p b" . consult-project-buffer)
         ("M-#" . consult-register-load)
         ("M-'" . consult-register-store)
         ("C-M-#" . consult-register)
         ("M-y" . consult-yank-pop)
         ("M-g e" . consult-compile-error)
         ("M-g r" . consult-grep-match)
         ("M-g f" . consult-flymake)
         ("M-g g" . consult-goto-line)
         ("M-g M-g" . consult-goto-line)
         ("M-g o" . consult-outline)
         ("M-g m" . consult-mark)
         ("M-g k" . consult-global-mark)
         ("M-g i" . consult-imenu)
         ("M-g I" . consult-imenu-multi)
         ("M-s d" . consult-find)
         ("M-s c" . consult-locate)
         ("M-s g" . consult-grep)
         ("M-s G" . consult-git-grep)
         ("M-s r" . consult-ripgrep)
         ("M-s l" . consult-line)
         ("M-s L" . consult-line-multi)
         ("M-s k" . consult-keep-lines)
         ("M-s u" . consult-focus-lines)
         ("M-s e" . consult-isearch-history)
         :map isearch-mode-map
         ("M-e" . consult-isearch-history)
         ("M-s e" . consult-isearch-history)
         ("M-s l" . consult-line)
         ("M-s L" . consult-line-multi)
         :map minibuffer-local-map
         ("M-s" . consult-history)
         ("M-r" . consult-history))
  :init
  (advice-add #'register-preview :override #'consult-register-window)
  (setq register-preview-delay 0.5
        xref-show-xrefs-function #'consult-xref
        xref-show-definitions-function #'consult-xref)
  :config
  (consult-customize
   consult-theme :preview-key '(:debounce 0.2 any)
   consult-ripgrep consult-git-grep consult-grep consult-man
   consult-bookmark consult-recent-file consult-xref
   consult-source-bookmark consult-source-file-register
   consult-source-recent-file consult-source-project-recent-file
   :preview-key '(:debounce 0.4 any))
  (setq consult-narrow-key "<"))

(use-package justl)

(use-package corfu
  :custom
  (corfu-auto t)
  (corfu-preselect 'directory)
  :hook (after-init . global-corfu-mode))

(use-package cape
  :bind ("C-c p" . cape-prefix-map)
  :init
  (add-hook 'completion-at-point-functions #'cape-dabbrev)
  (add-hook 'completion-at-point-functions #'cape-file)
  (add-hook 'completion-at-point-functions #'cape-elisp-block))

(use-package jinx
  :ensure nil
  :hook ((text-mode prog-mode conf-mode) . jinx-mode)
  :bind (("M-$" . jinx-correct)
         ("C-M-$" . jinx-languages)))

(defun my/org-dictionary-capf ()
  "Complete plain prose words from the dictionary."
  (unless (or (org-in-src-block-p)
              (save-excursion
                (skip-chars-backward "^ \t\n")
                (memq (char-after) '(?# ?: ?\\ ?\[ ?<))))
    (cape-dict)))

(defun my/org-completion-setup ()
  "Add dictionary completion to this Org buffer."
  (add-hook 'completion-at-point-functions #'my/org-dictionary-capf -10 t))

(with-eval-after-load 'cape
  (when-let* ((words (getenv "WORDLIST")))
    (setq cape-dict-file words)))

(use-package org
  :ensure nil
  :bind (("C-c a" . org-agenda)
         ("C-c c" . org-capture)
         ("C-c l" . org-store-link))
  :hook (org-mode . my/org-completion-setup)
  :custom
  (org-directory (expand-file-name "~/org/"))
  (org-agenda-files (list org-directory))
  (org-default-notes-file (expand-file-name "inbox.org" org-directory))
  (org-log-done 'time)
  (org-hide-emphasis-markers t)
  (org-pretty-entities t)
  (org-ellipsis "…")
  :config
  (make-directory org-directory t))

(use-package org-modern
  :hook ((org-mode . org-modern-mode)
         (org-agenda-finalize . org-modern-agenda)))

(use-package org-roam
  :custom
  (org-roam-directory (file-truename "~/org/roam/"))
  :bind (("C-c n l" . org-roam-buffer-toggle)
         ("C-c n f" . org-roam-node-find)
         ("C-c n g" . org-roam-graph)
         ("C-c n i" . org-roam-node-insert)
         ("C-c n c" . org-roam-capture)
         ("C-c n j" . org-roam-dailies-capture-today))
  :config
  (make-directory org-roam-directory t)
  (setq org-roam-node-display-template
        (concat "${title:*} " (propertize "${tags:10}" 'face 'org-tag)))
  (org-roam-db-autosync-mode))

(use-package treesit
  :ensure nil
  :demand t
  :config
  (setopt treesit-enabled-modes t))

(with-eval-after-load 'treesit
  (setopt treesit-auto-install-grammar 'ask))

(defun my/treesit-update-grammars ()
  "Rebuild installed grammars that have a known recipe."
  (interactive)
  (require 'treesit)
  (dolist (recipe treesit-language-source-alist)
    (when (treesit-language-available-p (car recipe))
      (treesit-install-language-grammar (car recipe)
                                        (car treesit-extra-load-path)))))

(use-package eglot
  :ensure nil
  :hook ((python-base-mode nix-mode
          c-mode c-ts-mode c++-mode c++-ts-mode
          js-mode js-ts-mode js-json-mode json-ts-mode)
         . eglot-ensure)
  :custom
  (eglot-autoshutdown t)
  (eglot-events-buffer-config '(:size 0))
  :config
  (add-to-list 'eglot-server-programs
               '((python-mode python-ts-mode) . ("ty" "server")))
  (add-to-list 'eglot-server-programs '(nix-mode . ("nixd")))
  (add-to-list 'eglot-server-programs
               '((c-mode c-ts-mode c++-mode c++-ts-mode)
                 . ("clangd" "--clang-tidy"))))

(defun my/ruff-with-eglot ()
  "Add Ruff diagnostics to Eglot-managed Python buffers."
  (when (derived-mode-p 'python-base-mode)
    (flymake-ruff-load)))

(use-package flymake-ruff
  :commands flymake-ruff-load
  :init
  (add-hook 'eglot-managed-mode-hook #'my/ruff-with-eglot))

(use-package nix-mode
  :mode "\\.nix\\'")

(use-package geiser-guile
  :custom
  (geiser-default-implementation 'guile))

(use-package rainbow-delimiters
  :hook ((emacs-lisp-mode scheme-mode) . rainbow-delimiters-mode))

(use-package apheleia
  :hook (after-init . apheleia-global-mode)
  :config
  (dolist (mode '(python-mode python-ts-mode))
    (setf (alist-get mode apheleia-mode-alist) '(ruff-isort ruff)))
  (dolist (mode '(js-mode js-ts-mode js-json-mode json-ts-mode))
    (setf (alist-get mode apheleia-mode-alist) 'dprint))
  (setf (alist-get 'scheme-mode apheleia-mode-alist) 'lisp-indent))

(use-package magit)

(use-package majutsu
  :vc (:url "https://github.com/0WD0/majutsu" :rev :newest)
  :commands (majutsu majutsu-log majutsu-dispatch))

(use-package dashboard
  :demand t
  :custom
  (dashboard-startup-banner 'logo)
  (dashboard-projects-backend 'project-el)
  (dashboard-items '((recents . 5) (projects . 5)))
  :config
  (dashboard-setup-startup-hook)
  (when (daemonp)
    (setq initial-buffer-choice #'dashboard-open)))

(use-package mood-line
  :hook (after-init . mood-line-mode))

(use-package nerd-icons-completion
  :hook (marginalia-mode . nerd-icons-completion-marginalia-setup))

(use-package nerd-icons-corfu
  :commands nerd-icons-corfu-formatter
  :init
  (with-eval-after-load 'corfu
    (add-to-list 'corfu-margin-formatters #'nerd-icons-corfu-formatter)))

(use-package nerd-icons-dired
  :hook (dired-mode . nerd-icons-dired-mode))
