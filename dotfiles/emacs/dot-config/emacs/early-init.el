;;; early-init.el --- generated from Config.org -*- lexical-binding: t; -*-
(setq gc-cons-threshold most-positive-fixnum)
(add-hook 'emacs-startup-hook
          (lambda () (setq gc-cons-threshold (* 32 1024 1024))))

(setq package-enable-at-startup nil
      load-prefer-newer t
      frame-inhibit-implied-resize t
      inhibit-startup-screen t
      native-comp-async-report-warnings-errors 'silent)

(push '(menu-bar-lines . 0) default-frame-alist)
(push '(tool-bar-lines . 0) default-frame-alist)
(push '(vertical-scroll-bars) default-frame-alist)
(push '(font . "Iosevka Nerd Font-12") default-frame-alist)

(when (and (fboundp 'startup-redirect-eln-cache)
           (native-comp-available-p))
  (startup-redirect-eln-cache
   (convert-standard-filename
    (expand-file-name "var/eln-cache/" user-emacs-directory))))
