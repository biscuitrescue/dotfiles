;;; iceclimber-theme.el -*- lexical-binding: t; -*-

(require 'autothemer)

(autothemer-deftheme
 iceclimber "A dark pastel Iceclimber theme based on the neomodern palette"

 ((((class color) (min-colors #xFFFFFF)))
  ;; ─────────────────────────────────────────────
  ;; Palette
  ;; ─────────────────────────────────────────────

  (iceclimber-bg           "#171719")
  (iceclimber-bg-alt       "#202022")
  (iceclimber-graphite     "#29292d")
  (iceclimber-sel-bg       "#2b2b30")
  (iceclimber-sel-fg       "#e9e9ff")

  (iceclimber-fg           "#e9e9ff")
  (iceclimber-fg-alt       "#e9e9ff")
  (iceclimber-muted        "#a2a2b2")
  (iceclimber-grey         "#424248")

  (iceclimber-black        "#171719")
  (iceclimber-white        "#e9e9ff")
  (iceclimber-white-alt    "#f1f1ff")

  (iceclimber-red          "#cf9dbd")
  (iceclimber-red-alt      "#d8b1ca")

  (iceclimber-green        "#90aba0")
  (iceclimber-green-alt    "#a4bbb2")

  (iceclimber-yellow       "#cfa18c")
  (iceclimber-yellow-alt   "#d9b7a7")

  (iceclimber-blue         "#87a1e6")
  (iceclimber-blue-alt     "#abbcf0")

  (iceclimber-magenta      "#8a88d1")
  (iceclimber-magenta-alt  "#b9b8e3")

  (iceclimber-cyan         "#6a969c")
  (iceclimber-cyan-alt     "#8eb0b5")

  (iceclimber-orange       "#cfa18c")
  (iceclimber-url          "#abbcf0")

  ;; Terminal / ANSI palette for Ghostel (separate from editor semantics).
  (iceclimber-term-black          "#171719")
  (iceclimber-term-red            "#cf9dbd")
  (iceclimber-term-green          "#90aba0")
  (iceclimber-term-yellow         "#cfa18c")
  (iceclimber-term-blue           "#87a1e6")
  (iceclimber-term-magenta        "#8a88d1")
  (iceclimber-term-cyan           "#6a969c")
  (iceclimber-term-white          "#e9e9ff")

  (iceclimber-term-bright-black   "#424248")
  (iceclimber-term-bright-red     "#d8b1ca")
  (iceclimber-term-bright-green   "#a4bbb2")
  (iceclimber-term-bright-yellow  "#d9b7a7")
  (iceclimber-term-bright-blue    "#abbcf0")
  (iceclimber-term-bright-magenta "#b9b8e3")
  (iceclimber-term-bright-cyan    "#8eb0b5")
  (iceclimber-term-bright-white   "#f1f1ff"))

  ((default
   (:foreground iceclimber-fg :background iceclimber-bg))

  ;; ────────────────────────────────────────────
  ;; Basic Emacs
  ;; ────────────────────────────────────────────

  (cursor
   (:background iceclimber-yellow))

  (region
   (:background iceclimber-sel-bg :foreground iceclimber-sel-fg))

  (highlight
   (:background iceclimber-sel-bg :foreground iceclimber-white))

  (hl-line
   (:background iceclimber-bg-alt :extend t))

  (fringe
   (:background iceclimber-bg))

  (shadow
   (:foreground iceclimber-muted))

  (link
   (:foreground iceclimber-url :underline t))

  (button
   (:foreground iceclimber-green-alt :underline t :weight 'bold))

  (warning
   (:foreground iceclimber-yellow))

  (success
   (:foreground iceclimber-green))

  (error
   (:foreground iceclimber-red))

  (escape-glyph
   (:foreground iceclimber-orange))

  (homoglyph
   (:foreground iceclimber-cyan))

  ;; ────────────────────────────────────────────
  ;; Line numbers
  ;; ────────────────────────────────────────────

  (line-number
   (:foreground iceclimber-grey
    :background iceclimber-bg))

  (line-number-current-line
   (:foreground iceclimber-blue
    :background iceclimber-bg
    :weight 'bold))

  ;; ────────────────────────────────────────────
  ;; Syntax highlighting
  ;; ────────────────────────────────────────────

  (font-lock-comment-face
   (:foreground iceclimber-orange :slant 'italic))

  (font-lock-doc-face
   (:foreground iceclimber-orange :slant 'italic))

  (font-lock-keyword-face
   (:foreground iceclimber-magenta :weight 'bold))

  (font-lock-builtin-face
   (:foreground iceclimber-blue))

  (font-lock-function-name-face
   (:foreground iceclimber-yellow :weight 'bold))

  (font-lock-function-call-face
   (:foreground iceclimber-yellow))

  (font-lock-type-face
   (:foreground iceclimber-blue :slant 'italic))

  (font-lock-constant-face
   (:foreground iceclimber-cyan))

  (font-lock-variable-name-face
   (:foreground iceclimber-yellow-alt))

  (font-lock-variable-use-face
   (:foreground iceclimber-fg))

  (font-lock-string-face
   (:foreground iceclimber-green-alt))

  (font-lock-preprocessor-face
   (:foreground iceclimber-magenta-alt))

  (font-lock-warning-face
   (:foreground iceclimber-red :weight 'bold))

  ;; ────────────────────────────────────────────
  ;; Search / matching
  ;; ────────────────────────────────────────────

  (match
   (:foreground iceclimber-yellow :weight 'bold))

  (isearch
   (:foreground iceclimber-black
    :background iceclimber-yellow
    :weight 'bold))

  (isearch-fail
   (:foreground iceclimber-white
    :background iceclimber-red))

  (lazy-highlight
   (:foreground iceclimber-fg
    :background iceclimber-graphite))

  ;; ────────────────────────────────────────────
  ;; Completion / Vertico
  ;; ────────────────────────────────────────────

  (minibuffer-prompt
   (:foreground iceclimber-blue :weight 'bold))

  (completions-common-part
   (:foreground iceclimber-yellow :weight 'bold))

  (completions-first-difference
   (:foreground iceclimber-red :weight 'bold))

  (completions-first-match
   (:foreground iceclimber-yellow :weight 'bold))

  (completions-highlight
   (:background iceclimber-sel-bg
    :foreground iceclimber-white
    :extend t))

  (completions-annotations
   (:foreground iceclimber-muted :slant 'italic))

  (vertico-current
   (:background iceclimber-sel-bg
    :foreground iceclimber-white
    :extend t))

  ;; ────────────────────────────────────────────
  ;; Orderless
  ;; ────────────────────────────────────────────

  (orderless-match-face-0
   (:foreground iceclimber-yellow :weight 'bold))

  (orderless-match-face-1
   (:foreground iceclimber-cyan :weight 'bold))

  (orderless-match-face-2
   (:foreground iceclimber-magenta :weight 'bold))

  (orderless-match-face-3
   (:foreground iceclimber-green :weight 'bold))

  ;; ────────────────────────────────────────────
  ;; Marginalia
  ;; ────────────────────────────────────────────

  (marginalia-documentation
   (:foreground iceclimber-muted :slant 'italic))

  (marginalia-file-priv-dir
   (:foreground iceclimber-blue))

  (marginalia-file-priv-date
   (:foreground iceclimber-muted))

  (marginalia-size
   (:foreground iceclimber-muted))

  (marginalia-number
   (:foreground iceclimber-cyan))

  (marginalia-type
   (:foreground iceclimber-magenta))

  (marginalia-key
   (:foreground iceclimber-yellow))

  ;; ────────────────────────────────────────────
  ;; Corfu
  ;; ────────────────────────────────────────────

  (corfu-default
   (:background iceclimber-bg-alt
    :foreground iceclimber-fg))

  (corfu-current
   (:background iceclimber-sel-bg
    :foreground iceclimber-white
    :weight 'bold))

  (corfu-bar
   (:background iceclimber-blue))

  (corfu-border
   (:background iceclimber-sel-bg))

  (corfu-annotations
   (:foreground iceclimber-muted
    :slant 'italic))

  (corfu-deprecated
   (:foreground iceclimber-grey
    :strike-through t))

  ;; ────────────────────────────────────────────
  ;; Which-Key
  ;; ────────────────────────────────────────────

  (which-key-key-face
   (:foreground iceclimber-yellow :weight 'bold))

  (which-key-command-description-face
   (:foreground iceclimber-fg))

  (which-key-group-description-face
   (:foreground iceclimber-magenta :weight 'bold))

  (which-key-local-map-description-face
   (:foreground iceclimber-blue))

  (which-key-note-face
   (:foreground iceclimber-muted))

  (which-key-separator-face
   (:foreground iceclimber-grey))

  ;; ────────────────────────────────────────────
  ;; Dired
  ;; ────────────────────────────────────────────

  (dired-directory
   (:foreground iceclimber-blue :weight 'bold))

;;;; dired

;; Ordinary filenames inherit the default face in Dired. Keep them bright
;; enough to read against the near-black background.
(dired-regular-file
 (:foreground iceclimber-fg-alt))

(diredfl-file-name
 (:foreground iceclimber-fg-alt))

(diredfl-file-name-symlink
 (:foreground iceclimber-cyan))

(dired-directory
 (:foreground iceclimber-blue :weight 'bold))

(dired-ignored
 (:foreground iceclimber-muted))

(dired-flagged
 (:foreground iceclimber-red))

(dired-header
 (:foreground iceclimber-magenta :weight 'bold))

(dired-mark
 (:foreground iceclimber-yellow :weight 'bold))

(dired-marked
 (:foreground iceclimber-magenta :weight 'bold :inverse-video t))

(dired-symlink
 (:foreground iceclimber-cyan :weight 'bold))

(dired-warning
 (:foreground iceclimber-yellow))

;;;; diredfl

(diredfl-dir-name
 (:foreground iceclimber-blue))

(diredfl-dir-priv
 (:foreground iceclimber-blue))

(diredfl-read-priv
 (:foreground iceclimber-blue))

(diredfl-write-priv
 (:foreground iceclimber-green))

(diredfl-exec-priv
 (:foreground iceclimber-yellow))

(diredfl-symlink
 (:foreground iceclimber-cyan))

(diredfl-link-priv
 (:foreground iceclimber-cyan))

(diredfl-other-priv
 (:foreground iceclimber-magenta))

(diredfl-no-priv
 (:foreground iceclimber-grey))

  ;; ────────────────────────────────────────────
  ;; Git / Diff HL
  ;; ────────────────────────────────────────────

  (diff-hl-insert
   (:foreground iceclimber-green-alt
    :background iceclimber-green-alt))

  (diff-hl-change
   (:foreground iceclimber-orange
    :background iceclimber-orange))

  (diff-hl-delete
   (:foreground iceclimber-red-alt
    :background iceclimber-red-alt))

  ;; ────────────────────────────────────────────
  ;; Magit
  ;; ────────────────────────────────────────────

  (magit-section-heading
   (:foreground iceclimber-yellow
    :weight 'bold))

  (magit-section-highlight
   (:background iceclimber-bg-alt))

  (magit-branch-local
   (:foreground iceclimber-blue))

  (magit-branch-remote
   (:foreground iceclimber-green))

  (magit-hash
   (:foreground iceclimber-blue))

  (magit-diff-added
   (:foreground iceclimber-green
    :background "#0f1a0f"))

  (magit-diff-added-highlight
   (:foreground iceclimber-green
    :background "#1a2a1a"))

  (magit-diff-removed
   (:foreground iceclimber-red
    :background "#1a0f0f"))

  (magit-diff-removed-highlight
   (:foreground iceclimber-red
    :background "#2a1a1a"))

  (magit-diff-context
   (:foreground iceclimber-muted))

  (magit-diff-context-highlight
   (:foreground iceclimber-grey
    :background iceclimber-bg-alt))

  ;; ────────────────────────────────────────────
  ;; LSP
  ;; ────────────────────────────────────────────

  (lsp-inlay-hint-face
   (:foreground iceclimber-muted))

  (lsp-inlay-hint-type-face
   (:foreground iceclimber-muted
    :slant 'italic))

  (lsp-inlay-hint-parameter-face
   (:foreground iceclimber-muted
    :slant 'italic))

  (lsp-face-highlight-textual
   (:background iceclimber-graphite))

  (lsp-face-highlight-read
   (:background iceclimber-graphite))

  (lsp-face-highlight-write
   (:background iceclimber-sel-bg))

  ;; ────────────────────────────────────────────
  ;; Flycheck
  ;; ────────────────────────────────────────────

  (flycheck-error
   (:underline (:style 'wave
               :color iceclimber-red)))

  (flycheck-warning
   (:underline (:style 'wave
               :color iceclimber-yellow)))

  (flycheck-info
   (:underline (:style 'wave
               :color iceclimber-blue)))

  ;; ────────────────────────────────────────────
  ;; Parentheses
  ;; ────────────────────────────────────────────

  (show-paren-match
   (:foreground iceclimber-yellow
    :weight 'bold
    :underline t))

  (show-paren-mismatch
   (:foreground iceclimber-black
    :background iceclimber-red
    :weight 'bold))

  ;; ────────────────────────────────────────────
  ;; Org
  ;; ────────────────────────────────────────────

  (org-level-1
   (:foreground iceclimber-magenta
    :weight 'bold
    :height 1.2))

  (org-level-2
   (:foreground iceclimber-blue
    :weight 'bold
    :height 1.1))

  (org-level-3
   (:foreground iceclimber-green
    :weight 'bold))

  (org-level-4
   (:foreground iceclimber-yellow-alt))

  (org-level-5
   (:foreground iceclimber-cyan))

  (org-level-6
   (:foreground iceclimber-orange))

  (org-document-title
   (:foreground iceclimber-white-alt
    :weight 'bold
    :height 1.5))

  (org-link
   (:foreground iceclimber-url
    :underline t))

  (org-todo
   (:foreground iceclimber-red
    :weight 'bold))

  (org-done
   (:foreground iceclimber-green-alt
    :weight 'bold))

  (org-warning
   (:foreground iceclimber-yellow))

  (org-date
   (:foreground iceclimber-blue))

  (org-verbatim
   (:foreground iceclimber-green-alt
    :weight 'bold
    :background iceclimber-graphite))

  (org-code
   (:foreground iceclimber-yellow
    :weight 'bold
    :background iceclimber-graphite))

  (org-block
   (:background iceclimber-graphite
    :extend t))

  (org-block-begin-line
   (:background iceclimber-graphite
    :foreground iceclimber-red-alt
    :extend t
    :weight 'bold
    :height 0.9))

  (org-block-end-line
   (:background iceclimber-graphite
    :foreground iceclimber-red-alt
    :extend t
    :weight 'bold
    :height 0.9))

  (org-quote
   (:background iceclimber-graphite
    :extend t))

  ;; ────────────────────────────────────────────
  ;; Modeline
  ;; ────────────────────────────────────────────

  (mode-line
   (:background iceclimber-sel-bg
    :foreground iceclimber-fg))

  (mode-line-inactive
   (:background iceclimber-bg
    :foreground iceclimber-grey))

  (doom-modeline-bar
   (:background iceclimber-magenta))

  (doom-modeline-panel
   (:background iceclimber-sel-bg
    :foreground iceclimber-fg))

  (doom-modeline-buffer-file
   (:foreground iceclimber-fg))

  (doom-modeline-buffer-path
   (:foreground iceclimber-blue))

  (doom-modeline-buffer-modified
   (:foreground iceclimber-yellow))

  (doom-modeline-project-dir
   (:foreground iceclimber-magenta
    :weight 'bold))

  (doom-modeline-project-parent
   (:foreground iceclimber-blue))

  (doom-modeline-project-root
   (:foreground iceclimber-magenta))

  (doom-modeline-info
   (:foreground iceclimber-green))

  (doom-modeline-warning
   (:foreground iceclimber-yellow))

  (doom-modeline-urgent
   (:foreground iceclimber-red))

  (doom-modeline-macro
   (:foreground iceclimber-magenta-alt))

  ;; ────────────────────────────────────────────
  ;; Meow
  ;; ────────────────────────────────────────────

  (meow-normal-indicator
   (:foreground iceclimber-blue
    :weight 'bold))

  (meow-insert-indicator
   (:foreground iceclimber-green
    :weight 'bold))

  (meow-motion-indicator
   (:foreground iceclimber-yellow
    :weight 'bold))

  (meow-keypad-indicator
   (:foreground iceclimber-magenta
    :weight 'bold))

  ;; ────────────────────────────────────────────
  ;; Ghostel / ANSI terminal palette
  ;; ────────────────────────────────────────────

  ;; Ghostel's terminal surface and 16 ANSI colors are styled through
  ;; ghostel-default and the ansi-color-* faces.

  (ghostel-default
   (:foreground iceclimber-term-white
    :background iceclimber-term-black))

  ;; Normal ANSI colors
  (ansi-color-black
   (:foreground iceclimber-term-black :background iceclimber-term-black))

  (ansi-color-red
   (:foreground iceclimber-term-red :background iceclimber-term-red))

  (ansi-color-green
   (:foreground iceclimber-term-green :background iceclimber-term-green))

  (ansi-color-yellow
   (:foreground iceclimber-term-yellow :background iceclimber-term-yellow))

  (ansi-color-blue
   (:foreground iceclimber-term-blue :background iceclimber-term-blue))

  (ansi-color-magenta
   (:foreground iceclimber-term-magenta :background iceclimber-term-magenta))

  (ansi-color-cyan
   (:foreground iceclimber-term-cyan :background iceclimber-term-cyan))

  (ansi-color-white
   (:foreground iceclimber-term-white :background iceclimber-term-white))

  ;; Bright ANSI colors
  (ansi-color-bright-black
   (:foreground iceclimber-term-bright-black
    :background iceclimber-term-bright-black))

  (ansi-color-bright-red
   (:foreground iceclimber-term-bright-red
    :background iceclimber-term-bright-red))

  (ansi-color-bright-green
   (:foreground iceclimber-term-bright-green
    :background iceclimber-term-bright-green))

  (ansi-color-bright-yellow
   (:foreground iceclimber-term-bright-yellow
    :background iceclimber-term-bright-yellow))

  (ansi-color-bright-blue
   (:foreground iceclimber-term-bright-blue
    :background iceclimber-term-bright-blue))

  (ansi-color-bright-magenta
   (:foreground iceclimber-term-bright-magenta
    :background iceclimber-term-bright-magenta))

  (ansi-color-bright-cyan
   (:foreground iceclimber-term-bright-cyan
    :background iceclimber-term-bright-cyan))

  (ansi-color-bright-white
   (:foreground iceclimber-term-bright-white
    :background iceclimber-term-bright-white))

  ;; Terminal text attributes
  (ansi-color-bold
   (:weight 'bold))

  (ansi-color-italic
   (:slant 'italic))

  ;; ────────────────────────────────────────────
  ;; Popup / Header / Tab UI
  ;; ────────────────────────────────────────────

  (header-line
   (:background iceclimber-bg
    :foreground iceclimber-fg))

  (tab-bar
   (:background iceclimber-bg
    :foreground iceclimber-muted))

  (tab-bar-tab
   (:background iceclimber-sel-bg
    :foreground iceclimber-white
    :weight 'bold))

  (tab-bar-tab-inactive
   (:background iceclimber-bg
    :foreground iceclimber-grey))

  (window-divider
   (:foreground iceclimber-graphite))

  (window-divider-first-pixel
   (:foreground iceclimber-graphite))

  (window-divider-last-pixel
   (:foreground iceclimber-graphite))

  ;; ────────────────────────────────────────────
  ;; Doom Dashboard
  ;; ────────────────────────────────────────────

  (doom-dashboard-banner
   (:foreground iceclimber-magenta))

  (doom-dashboard-menu-title
   (:foreground iceclimber-yellow
    :weight 'bold))

  (doom-dashboard-menu-desc
   (:foreground iceclimber-muted))

  (doom-dashboard-loaded
   (:foreground iceclimber-green))

  (doom-dashboard-footer
   (:foreground iceclimber-muted
    :slant 'italic))

  ;; ────────────────────────────────────────────
  ;; Misc
  ;; ────────────────────────────────────────────

  (tooltip
   (:background iceclimber-graphite
    :foreground iceclimber-fg))

  (widget-field
   (:background iceclimber-graphite
    :foreground iceclimber-fg))

  (secondary-selection
   (:background iceclimber-graphite
    :foreground iceclimber-fg)))


 ;; ─────────────────────────────────────────────
 ;; Theme variables
 ;; ─────────────────────────────────────────────

 (custom-theme-set-variables
  'iceclimber

  `(ansi-color-names-vector
    [,iceclimber-term-black
     ,iceclimber-term-red
     ,iceclimber-term-green
     ,iceclimber-term-yellow
     ,iceclimber-term-blue
     ,iceclimber-term-magenta
     ,iceclimber-term-cyan
     ,iceclimber-term-white])

  `(pdf-view-midnight-colors
    '(,iceclimber-fg . ,iceclimber-bg))))


;; ─────────────────────────────────────────────
;; Terminal frames
;; ─────────────────────────────────────────────

(when (not (display-graphic-p))
  (setq terminal-frame-background-mode 'dark)

  (custom-theme-set-faces
   'iceclimber

   `(default
     ((t (:foreground "#e9e9ff"
          :background "#171719"))))

   `(cursor
     ((t (:background "#cfa18c"))))

   `(region
     ((t (:background "#2b2b30"))))

   `(mode-line
     ((t (:foreground "#e9e9ff"
          :background "#2b2b30"))))

   `(mode-line-inactive
     ((t (:foreground "#424248"
          :background "#171719"))))))


(provide-theme 'iceclimber)
