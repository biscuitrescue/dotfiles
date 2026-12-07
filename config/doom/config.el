;;; $DOOMDIR/config.el -*- lexical-binding: t; -*-

(setq user-full-name "Karttikeya Sinha"
      user-mail-address "karttikeyasinha11@gmail.com")

(setq auto-save-default t
      make-backup-files t)

(setq confirm-kill-emacs nil)

(setq scroll-margin 0)
(setq indent-tabs-mode t
      tab-width 4)

(setq doom-theme 'onyx)
(setq doom-font (font-spec :family "Zed Mono" :size 15))
(setq doom-variable-pitch-font (font-spec :family "Zed Mono" :size 15))
(after! doom-themes
  (setq doom-themes-enable-bold t
        doom-themes-enable-italic t))
(custom-set-faces!
  '(font-lock-comment-face :slant italic)
  '(font-lock-keyword-face :weight bold))

(setq display-line-numbers-type 'absolute)

(setq org-directory "~/lang/org")
(setq flyspell-issue-welcome-flag nil)

(setq racer-rust-src-path "/home/cafo/.rustup/toolchains/nightly-x86_64-unknown-linux-gnu/lib/rustlib/src/rust/library")
(after! rustic
  (setq lsp-rust-server 'rust-analyzer))

(after! flycheck
  (setq flycheck-disabled-checkers '(c/c++-clang c/c++-gcc)))

(after! lsp-clangd
  (setq lsp-clients-clangd-executable "clangd"))


(setq package-install-upgrade-built-in t)

(setq term-terminal-parameter '("xterm-256color"))

(defhydra hydra-resize (:hint nil)
  "
Resize window
_h_: ← shrink   _l_: → enlarge
_j_: ↓ shrink   _k_: ↑ enlarge
_q_: quit       _RET_: set
"
  ("h" shrink-window-horizontally)
  ("l" enlarge-window-horizontally)
  ("j" shrink-window)
  ("k" enlarge-window)
  ("RET" (message "Window size set!") :exit t)
  ("q" nil :exit t))

(map! :leader
      :desc "Project files"
      "SPC" #'projectile-find-file

      :desc "Resize window"
      "w r" #'hydra-resize/body

      :desc "Open Dired"
      "-" #'dired-jump

      :desc "Create empty file"
      "f =" #'dired-create-empty-file

      :desc "Find File:"
      "." #'find-file

      :desc "Buffers"
      "," #'consult-buffer

      :desc "Line"
      "/" #'consult-ripgrep

      "d h" #'windmove-left
      "d j" #'windmove-down
      "d k" #'windmove-up
      "d l" #'windmove-right)

(map! :map meow-normal-state-keymap
      "/" #'consult-line)

(setq blink-cursor-mode t
      blink-cursor-interval 0.5
      blink-cursor-delay 0.2
      blink-cursor-blinks 0)

(blink-cursor-mode t)

(after! meow
  (setq meow-cursor-type-normal 'box
        meow-cursor-type-insert 'bar
        meow-cursor-type-motion 'hollow
        meow-cursor-type-keypad 'hollow))

(setq doom-modeline-height 25)
(setq dired-kill-when-opening-new-dired-buffer t)

;; Claude Code
(use-package! claude-code-ide
  :bind ("C-c C-'" . claude-code-ide-menu) ; Set your favorite keybinding
  :config
  (setq claude-code-ide-terminal-backend 'ghostel)
  (claude-code-ide-emacs-tools-setup)) ; Optionally enable Emacs MCP tools

;; ultra-scroll disables `mwheel-coalesce-scroll-events', so a touchpad emits
;; one wheel event per pixel delta. Ghostel forwards each one as a full wheel
;; tick, which makes mouse-tracking TUIs (Claude Code) scroll far too fast.
;; Accumulate the pixel deltas and forward one tick per N pixels instead.
(defvar +ghostel-scroll-pixels-per-tick 40
  "Pixels of touchpad travel per wheel tick sent to a ghostel terminal.
Higher is slower.")

(defvar-local +ghostel--scroll-accum 0)
(defvar-local +ghostel--scroll-button nil)

(after! ghostel
  (defadvice! +ghostel-throttle-scroll-a (fn event button)
    :around #'ghostel--forward-scroll-event
    (let ((dy (cdr-safe (nth 4 event))))
      (if (not (and (numberp dy)
                    ghostel--term
                    (ghostel--terminal-input-mode-p)
                    (seq-some (lambda (mode) (ghostel--mode-enabled ghostel--term mode))
                              '(1000 1002 1003))))
          (funcall fn event button)
        (unless (eq button +ghostel--scroll-button)
          (setq +ghostel--scroll-button button
                +ghostel--scroll-accum 0))
        (cl-incf +ghostel--scroll-accum (abs dy))
        (when (>= +ghostel--scroll-accum +ghostel-scroll-pixels-per-tick)
          (setq +ghostel--scroll-accum 0)
          (funcall fn event button))
        t))))

(after! org

  (map! :map org-mode-map
        "C-RET" #'org-insert-heading-respect-content
        [C-return] #'org-insert-heading-respect-content

        "RET" #'org-return-and-maybe-indent))

(with-eval-after-load 'org
  (define-key org-mode-map (kbd "C-c c")
              (lambda ()
                (interactive)
                (org-emphasize ?~)))
  (define-key org-mode-map (kbd "C-c b")
              (lambda ()
                (interactive)
                (org-emphasize ?*)))
  (define-key org-mode-map (kbd "C-c v")
              (lambda ()
                (interactive)
                (org-emphasize ?=))))

(set-frame-parameter nil 'alpha-background 90)
(add-to-list 'default-frame-alist '(alpha-background . 90))
