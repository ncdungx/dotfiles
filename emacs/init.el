;; -*- lexical-binding: t; -*-
(setq make-backup-files nil)
(tool-bar-mode -1)
(menu-bar-mode -1)
(which-key-mode 1)
(global-visual-line-mode 1)
(pixel-scroll-precision-mode 1)
(add-hook 'text-mode-hook #'display-line-numbers-mode)
(add-hook 'prog-mode-hook #'display-line-numbers-mode)
(set-message-beep 'silent)

(add-to-list 'default-frame-alist '(font . "JetBrains Mono-11"))

(require 'package)
(add-to-list 'package-archives '("melpa" . "https://melpa.org/packages/") t)
(package-initialize)
(require 'use-package-ensure)
(setq use-package-always-ensure t)

(use-package tex
  :ensure auctex
;;  :hook (LaTeX-mode . prettify-symbols-mode)
  :config
  (setq-default TeX-master nil)
  (setq TeX-view-program-selection '((output-pdf "PDF Tools"))
	TeX-source-correlate-mode t
	TeX-source-correlate-start-server t
	TeX-auto-save t
	TeX-parse-self t
	TeX-save-query nil)
  (add-hook 'TeX-after-compilation-finished-functions #'TeX-revert-document-buffer))

(use-package cdlatex
  :hook (LaTeX-mode . turn-on-cdlatex)
  :bind (:map cdlatex-mode-map ("<tab>" . cdlatex-tab)))

(use-package pdf-tools
  :vc (:url "https://github.com/alberti42/pdf-tools" :branch "master" :lisp-dir "lisp" :rev :newest)
  :init
  (pdf-loader-install))



(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(package-selected-packages '(pdf-tools)))
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 )
