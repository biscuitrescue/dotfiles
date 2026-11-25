;;; onyx-theme.el -*- lexical-binding: t; -*-

(require 'autothemer)

(autothemer-deftheme
 onyx "A pastel onyx theme based on Kitty colors"

 ((((class color) (min-colors #xFFFFFF)))
  ;; ─────────────────────────────────────────────
  ;; Palette
  ;; ─────────────────────────────────────────────

  (onyx-bg           "#0c0c0c")
  (onyx-bg-alt       "#111111")
  (onyx-graphite     "#1a1a1a")
  (onyx-sel-bg       "#293334")
  (onyx-sel-fg       "#cecece")

  (onyx-fg           "#bdc4a7")
  (onyx-fg-alt       "#cecece")
  (onyx-muted        "#837A75")
  (onyx-grey         "#393D3F")

  (onyx-black        "#0c0c0c")
  (onyx-white        "#ffffff")
  (onyx-white-alt    "#F7F0F5")

  (onyx-red          "#F02D3A")
  (onyx-red-alt      "#F45B69")

  (onyx-green        "#9FC490")
  (onyx-green-alt    "#70AE6E")

  (onyx-yellow       "#FFE55C")
  (onyx-yellow-alt   "#F0C080")

  (onyx-blue         "#9aa8d4")
  (onyx-blue-alt     "#7180ac")

  (onyx-magenta      "#987284")
  (onyx-magenta-alt  "#9B5094")

  (onyx-cyan         "#99EDCC")
  (onyx-cyan-alt     "#75BBA7")

  (onyx-orange       "#F49D6E")
  (onyx-url          "#FFCAD4")

  ;; Terminal / ANSI palette for Ghostel (separate from editor semantics).
  (onyx-term-black          "#0c0c0c")
  (onyx-term-red            "#F02D3A")
  (onyx-term-green          "#9FC490")
  (onyx-term-yellow         "#F9DF74")
  (onyx-term-blue           "#7e8dba")
  (onyx-term-magenta        "#987284")
  (onyx-term-cyan           "#99EDCC")
  (onyx-term-white          "#bdc4a7")

  (onyx-term-bright-black   "#393D3F")
  (onyx-term-bright-red     "#F45B69")
  (onyx-term-bright-green   "#70AE6E")
  (onyx-term-bright-yellow  "#E6C79C")
  (onyx-term-bright-blue    "#7180ac")
  (onyx-term-bright-magenta "#9B5094")
  (onyx-term-bright-cyan    "#75BBA7")
  (onyx-term-bright-white   "#ffffff"))

 ;; ─────────────────────────────────────────────
 ;; Faces
 ;; ─────────────────────────────────────────────

 ((default
   (:foreground onyx-fg :background onyx-bg))

  ;; ────────────────────────────────────────────
  ;; Basic Emacs
  ;; ────────────────────────────────────────────

  (cursor
   (:background onyx-yellow))

  (region
   (:background onyx-sel-bg :foreground onyx-sel-fg))

  (highlight
   (:background onyx-sel-bg :foreground onyx-fg))

  (hl-line
   (:background onyx-bg-alt :extend t))

  (fringe
   (:background onyx-bg))

  (shadow
   (:foreground onyx-muted))

  (link
   (:foreground onyx-url :underline t))

  (button
   (:foreground onyx-green-alt :underline t :weight 'bold))

  (warning
   (:foreground onyx-yellow))

  (success
   (:foreground onyx-green))

  (error
   (:foreground onyx-red))

  (escape-glyph
   (:foreground onyx-orange))

  (homoglyph
   (:foreground onyx-cyan))

  ;; ────────────────────────────────────────────
  ;; Line numbers
  ;; ────────────────────────────────────────────

  (line-number
   (:foreground onyx-grey
    :background onyx-bg))

  (line-number-current-line
   (:foreground onyx-blue
    :background onyx-bg
    :weight 'bold))

  ;; ────────────────────────────────────────────
  ;; Syntax highlighting
  ;; ────────────────────────────────────────────

  (font-lock-comment-face
   (:foreground onyx-yellow-alt :slant 'italic))

  (font-lock-doc-face
   (:foreground onyx-orange :slant 'italic))

  (font-lock-keyword-face
   (:foreground onyx-fg :weight 'bold))

  (font-lock-builtin-face
   (:foreground onyx-blue))

  (font-lock-function-name-face
   (:foreground onyx-blue :weight 'bold))

  (font-lock-function-call-face
   (:foreground onyx-yellow-alt :weight 'bold))

  (font-lock-type-face
   (:foreground onyx-yellow :slant 'italic))

  (font-lock-constant-face
   (:foreground onyx-cyan))

  (font-lock-variable-name-face
   (:foreground onyx-fg))

  (font-lock-variable-use-face
   (:foreground onyx-fg))

  (font-lock-string-face
   (:foreground onyx-green-alt))

  (font-lock-preprocessor-face
   (:foreground onyx-magenta))

  (font-lock-warning-face
   (:foreground onyx-red :weight 'bold))

  ;; ────────────────────────────────────────────
  ;; Tree-sitter
  ;; ────────────────────────────────────────────

  (tree-sitter-hl-face:keyword
   (:foreground onyx-fg :weight 'bold))

  (tree-sitter-hl-face:function
   (:foreground onyx-blue :weight 'bold))

  (tree-sitter-hl-face:function.call
   (:foreground onyx-yellow-alt :weight 'bold))

  ;; ────────────────────────────────────────────
  ;; Eglot semantic tokens
  ;; ────────────────────────────────────────────

  ;; Eglot stacks these faces on top of the font-lock face. By default
  ;; the modifier faces inherit font-lock-function-name-face or
  ;; font-lock-builtin-face, which paints declared variables and
  ;; library symbols blue. Clear them so the face underneath decides.

  (eglot-semantic-definition
   (:inherit nil))

  (eglot-semantic-declaration
   (:inherit nil))

  (eglot-semantic-modification
   (:inherit nil))

  (eglot-semantic-defaultLibrary
   (:inherit nil))

  (eglot-semantic-readonly
   (:inherit nil))

  ;; Leave function and method to font-lock, so definitions keep
  ;; font-lock-function-name-face and calls keep
  ;; font-lock-function-call-face.

  (eglot-semantic-function
   (:inherit nil))

  (eglot-semantic-method
   (:inherit nil))

  ;; ────────────────────────────────────────────
  ;; Search / matching
  ;; ────────────────────────────────────────────

  (match
   (:foreground onyx-yellow :weight 'bold))

  (isearch
   (:foreground onyx-black
    :background onyx-yellow
    :weight 'bold))

  (isearch-fail
   (:foreground onyx-fg
    :background onyx-red))

  (lazy-highlight
   (:foreground onyx-fg
    :background onyx-graphite))

  ;; ────────────────────────────────────────────
  ;; Completion / Vertico
  ;; ────────────────────────────────────────────

  (minibuffer-prompt
   (:foreground onyx-blue :weight 'bold))

  (completions-common-part
   (:foreground onyx-yellow :weight 'bold))

  (completions-first-difference
   (:foreground onyx-red :weight 'bold))

  (completions-first-match
   (:foreground onyx-yellow :weight 'bold))

  (completions-highlight
   (:background onyx-sel-bg
    :foreground onyx-fg
    :extend t))

  (completions-annotations
   (:foreground onyx-muted :slant 'italic))

  (vertico-current
   (:background onyx-sel-bg
    :foreground onyx-fg
    :extend t))

  ;; ────────────────────────────────────────────
  ;; Orderless
  ;; ────────────────────────────────────────────

  (orderless-match-face-0
   (:foreground onyx-yellow :weight 'bold))

  (orderless-match-face-1
   (:foreground onyx-cyan :weight 'bold))

  (orderless-match-face-2
   (:foreground onyx-magenta :weight 'bold))

  (orderless-match-face-3
   (:foreground onyx-green :weight 'bold))

  ;; ────────────────────────────────────────────
  ;; Marginalia
  ;; ────────────────────────────────────────────

  (marginalia-documentation
   (:foreground onyx-muted :slant 'italic))

  (marginalia-file-priv-dir
   (:foreground onyx-blue))

  (marginalia-file-priv-date
   (:foreground onyx-muted))

  (marginalia-size
   (:foreground onyx-muted))

  (marginalia-number
   (:foreground onyx-cyan))

  (marginalia-type
   (:foreground onyx-magenta))

  (marginalia-key
   (:foreground onyx-yellow))

  ;; ────────────────────────────────────────────
  ;; Corfu
  ;; ────────────────────────────────────────────

  (corfu-default
   (:background onyx-bg-alt
    :foreground onyx-fg))

  (corfu-current
   (:background onyx-sel-bg
    :foreground onyx-fg
    :weight 'bold))

  (corfu-bar
   (:background onyx-blue))

  (corfu-border
   (:background onyx-sel-bg))

  (corfu-annotations
   (:foreground onyx-muted
    :slant 'italic))

  (corfu-deprecated
   (:foreground onyx-grey
    :strike-through t))

  ;; ────────────────────────────────────────────
  ;; Which-Key
  ;; ────────────────────────────────────────────

  (which-key-key-face
   (:foreground onyx-yellow :weight 'bold))

  (which-key-command-description-face
   (:foreground onyx-fg))

  (which-key-group-description-face
   (:foreground onyx-magenta :weight 'bold))

  (which-key-local-map-description-face
   (:foreground onyx-blue))

  (which-key-note-face
   (:foreground onyx-muted))

  (which-key-separator-face
   (:foreground onyx-grey))

  ;; ────────────────────────────────────────────
  ;; Dired
  ;; ────────────────────────────────────────────

  (dired-directory
   (:foreground onyx-blue :weight 'bold))

;;;; dired

  (dired-directory
   (:foreground onyx-blue))

  (dired-ignored
   (:foreground onyx-grey))

  (dired-flagged
   (:foreground onyx-red))

  (dired-header
   (:foreground onyx-magenta :weight 'bold))

  (dired-mark
   (:foreground onyx-yellow :weight 'bold))

  (dired-marked
   (:foreground onyx-magenta :weight 'bold :inverse-video t))

  (dired-symlink
   (:foreground onyx-cyan :weight 'bold))

  (dired-warning
   (:foreground onyx-yellow))

;;;; diredfl

  (diredfl-dir-name
   (:foreground onyx-blue))

  (diredfl-dir-priv
   (:foreground onyx-blue))

  (diredfl-read-priv
   (:foreground onyx-blue))

  (diredfl-write-priv
   (:foreground onyx-green))

  (diredfl-exec-priv
   (:foreground onyx-yellow))

  (diredfl-symlink
   (:foreground onyx-cyan))

  (diredfl-link-priv
   (:foreground onyx-cyan))

  (diredfl-other-priv
   (:foreground onyx-magenta))

  (diredfl-no-priv
   (:foreground onyx-grey))

  ;; ────────────────────────────────────────────
  ;; Git / Diff HL
  ;; ────────────────────────────────────────────

  (diff-hl-insert
   (:foreground onyx-green-alt
    :background onyx-green-alt))

  (diff-hl-change
   (:foreground onyx-orange
    :background onyx-orange))

  (diff-hl-delete
   (:foreground onyx-red-alt
    :background onyx-red-alt))

  ;; ────────────────────────────────────────────
  ;; Magit
  ;; ────────────────────────────────────────────

  (magit-section-heading
   (:foreground onyx-yellow
    :weight 'bold))

  (magit-section-highlight
   (:background onyx-bg-alt))

  (magit-branch-local
   (:foreground onyx-blue))

  (magit-branch-remote
   (:foreground onyx-green))

  (magit-hash
   (:foreground onyx-blue))

  (magit-diff-added
   (:foreground onyx-green
    :background "#0f1a0f"))

  (magit-diff-added-highlight
   (:foreground onyx-green
    :background "#1a2a1a"))

  (magit-diff-removed
   (:foreground onyx-red
    :background "#1a0f0f"))

  (magit-diff-removed-highlight
   (:foreground onyx-red
    :background "#2a1a1a"))

  (magit-diff-context
   (:foreground onyx-muted))

  (magit-diff-context-highlight
   (:foreground onyx-grey
    :background onyx-bg-alt))

  ;; ────────────────────────────────────────────
  ;; LSP
  ;; ────────────────────────────────────────────

  (lsp-inlay-hint-face
   (:foreground onyx-muted))

  (lsp-inlay-hint-type-face
   (:foreground onyx-muted
    :slant 'italic))

  (lsp-inlay-hint-parameter-face
   (:foreground onyx-muted
    :slant 'italic))

  (lsp-face-highlight-textual
   (:background onyx-graphite))

  (lsp-face-highlight-read
   (:background onyx-graphite))

  (lsp-face-highlight-write
   (:background onyx-sel-bg))

  ;; ────────────────────────────────────────────
  ;; Flycheck
  ;; ────────────────────────────────────────────

  (flycheck-error
   (:underline (:style 'wave
                :color onyx-red)))

  (flycheck-warning
   (:underline (:style 'wave
                :color onyx-yellow)))

  (flycheck-info
   (:underline (:style 'wave
                :color onyx-blue)))

  ;; ────────────────────────────────────────────
  ;; Parentheses
  ;; ────────────────────────────────────────────

  (show-paren-match
   (:foreground onyx-yellow
    :weight 'bold
    :underline t))

  (show-paren-mismatch
   (:foreground onyx-black
    :background onyx-red
    :weight 'bold))

  ;; ────────────────────────────────────────────
  ;; Org
  ;; ────────────────────────────────────────────

  (org-level-1
   (:foreground onyx-magenta
    :weight 'bold
    :height 1.2))

  (org-level-2
   (:foreground onyx-blue
    :weight 'bold
    :height 1.1))

  (org-level-3
   (:foreground onyx-green
    :weight 'bold))

  (org-level-4
   (:foreground onyx-yellow-alt))

  (org-level-5
   (:foreground onyx-cyan))

  (org-level-6
   (:foreground onyx-orange))

  (org-document-title
   (:foreground onyx-white-alt
    :weight 'bold
    :height 1.5))

  (org-link
   (:foreground onyx-url
    :underline t))

  (org-todo
   (:foreground onyx-red
    :weight 'bold))

  (org-done
   (:foreground onyx-green-alt
    :weight 'bold))

  (org-warning
   (:foreground onyx-yellow))

  (org-date
   (:foreground onyx-blue))

  (org-verbatim
   (:foreground onyx-green-alt
    :weight 'bold
    :background onyx-graphite))

  (org-code
   (:foreground onyx-yellow
    :weight 'bold
    :background onyx-graphite))

  (org-block
   (:background onyx-graphite
    :extend t))

  (org-block-begin-line
   (:background onyx-graphite
    :foreground onyx-red-alt
    :extend t
    :weight 'bold
    :height 0.9))

  (org-block-end-line
   (:background onyx-graphite
    :foreground onyx-red-alt
    :extend t
    :weight 'bold
    :height 0.9))

  (org-quote
   (:background onyx-graphite
    :extend t))

  ;; ────────────────────────────────────────────
  ;; Modeline
  ;; ────────────────────────────────────────────

  (mode-line
   (:background onyx-sel-bg
    :foreground onyx-fg))

  (mode-line-inactive
   (:background onyx-bg
    :foreground onyx-grey))

  (doom-modeline-bar
   (:background onyx-magenta))

  (doom-modeline-panel
   (:background onyx-sel-bg
    :foreground onyx-fg))

  (doom-modeline-buffer-file
   (:foreground onyx-fg))

  (doom-modeline-buffer-path
   (:foreground onyx-blue))

  (doom-modeline-buffer-modified
   (:foreground onyx-yellow))

  (doom-modeline-project-dir
   (:foreground onyx-magenta
    :weight 'bold))

  (doom-modeline-project-parent
   (:foreground onyx-blue))

  (doom-modeline-project-root
   (:foreground onyx-magenta))

  (doom-modeline-info
   (:foreground onyx-green))

  (doom-modeline-warning
   (:foreground onyx-yellow))

  (doom-modeline-urgent
   (:foreground onyx-red))

  (doom-modeline-macro
   (:foreground onyx-magenta-alt))

  ;; ────────────────────────────────────────────
  ;; Meow
  ;; ────────────────────────────────────────────

  (meow-normal-indicator
   (:foreground onyx-blue
    :weight 'bold))

  (meow-insert-indicator
   (:foreground onyx-green
    :weight 'bold))

  (meow-motion-indicator
   (:foreground onyx-yellow
    :weight 'bold))

  (meow-keypad-indicator
   (:foreground onyx-magenta
    :weight 'bold))

  ;; ────────────────────────────────────────────
  ;; VTerm
  ;; ────────────────────────────────────────────

  (vterm-color-black
   (:foreground onyx-bg
    :background onyx-bg))

  (vterm-color-red
   (:foreground onyx-red
    :background onyx-red))

  (vterm-color-green
   (:foreground onyx-green
    :background onyx-green))

  (vterm-color-yellow
   (:foreground onyx-yellow
    :background onyx-yellow))

  (vterm-color-blue
   (:foreground onyx-blue
    :background onyx-blue))

  (vterm-color-magenta
   (:foreground onyx-magenta
    :background onyx-magenta))

  (vterm-color-cyan
   (:foreground onyx-cyan
    :background onyx-cyan))

  (vterm-color-white
   (:foreground onyx-fg
    :background onyx-fg))

  ;; ────────────────────────────────────────────
  ;; Ghostel / ANSI terminal palette
  ;; ────────────────────────────────────────────

  ;; Ghostel's terminal surface and 16 ANSI colors are styled through
  ;; ghostel-default and the ansi-color-* faces.

  (ghostel-default
   (:foreground onyx-term-white
    :background onyx-term-black))

  ;; Normal ANSI colors
  (ansi-color-black
   (:foreground onyx-term-black :background onyx-term-black))

  (ansi-color-red
   (:foreground onyx-term-red :background onyx-term-red))

  (ansi-color-green
   (:foreground onyx-term-green :background onyx-term-green))

  (ansi-color-yellow
   (:foreground onyx-term-yellow :background onyx-term-yellow))

  (ansi-color-blue
   (:foreground onyx-term-blue :background onyx-term-blue))

  (ansi-color-magenta
   (:foreground onyx-term-magenta :background onyx-term-magenta))

  (ansi-color-cyan
   (:foreground onyx-term-cyan :background onyx-term-cyan))

  (ansi-color-white
   (:foreground onyx-term-white :background onyx-term-white))

  ;; Bright ANSI colors
  (ansi-color-bright-black
   (:foreground onyx-term-bright-black
    :background onyx-term-bright-black))

  (ansi-color-bright-red
   (:foreground onyx-term-bright-red
    :background onyx-term-bright-red))

  (ansi-color-bright-green
   (:foreground onyx-term-bright-green
    :background onyx-term-bright-green))

  (ansi-color-bright-yellow
   (:foreground onyx-term-bright-yellow
    :background onyx-term-bright-yellow))

  (ansi-color-bright-blue
   (:foreground onyx-term-bright-blue
    :background onyx-term-bright-blue))

  (ansi-color-bright-magenta
   (:foreground onyx-term-bright-magenta
    :background onyx-term-bright-magenta))

  (ansi-color-bright-cyan
   (:foreground onyx-term-bright-cyan
    :background onyx-term-bright-cyan))

  (ansi-color-bright-white
   (:foreground onyx-term-bright-white
    :background onyx-term-bright-white))

  ;; Terminal text attributes
  (ansi-color-bold
   (:weight 'bold))

  (ansi-color-italic
   (:slant 'italic))

  ;; ────────────────────────────────────────────
  ;; Popup / Header / Tab UI
  ;; ────────────────────────────────────────────

  (header-line
   (:background onyx-bg
    :foreground onyx-fg))

  (tab-bar
   (:background onyx-bg
    :foreground onyx-muted))

  (tab-bar-tab
   (:background onyx-sel-bg
    :foreground onyx-fg
    :weight 'bold))

  (tab-bar-tab-inactive
   (:background onyx-bg
    :foreground onyx-grey))

  (window-divider
   (:foreground onyx-graphite))

  (window-divider-first-pixel
   (:foreground onyx-graphite))

  (window-divider-last-pixel
   (:foreground onyx-graphite))

  ;; ────────────────────────────────────────────
  ;; Doom Dashboard
  ;; ────────────────────────────────────────────

  (doom-dashboard-banner
   (:foreground onyx-magenta))

  (doom-dashboard-menu-title
   (:foreground onyx-yellow
    :weight 'bold))

  (doom-dashboard-menu-desc
   (:foreground onyx-muted))

  (doom-dashboard-loaded
   (:foreground onyx-green))

  (doom-dashboard-footer
   (:foreground onyx-muted
    :slant 'italic))

  ;; ────────────────────────────────────────────
  ;; Misc
  ;; ────────────────────────────────────────────

  (tooltip
   (:background onyx-graphite
    :foreground onyx-fg))

  (widget-field
   (:background onyx-graphite
    :foreground onyx-fg))

  (secondary-selection
   (:background onyx-graphite
    :foreground onyx-fg)))


 ;; ─────────────────────────────────────────────
 ;; Theme variables
 ;; ─────────────────────────────────────────────

 (custom-theme-set-variables
  'onyx

  `(ansi-color-names-vector
    [,onyx-term-black
     ,onyx-term-red
     ,onyx-term-green
     ,onyx-term-yellow
     ,onyx-term-blue
     ,onyx-term-magenta
     ,onyx-term-cyan
     ,onyx-term-white])

  `(pdf-view-midnight-colors
    '(,onyx-fg . ,onyx-bg))))


;; ─────────────────────────────────────────────
;; Terminal frames
;; ─────────────────────────────────────────────

(when (not (display-graphic-p))
  (setq terminal-frame-background-mode 'dark)

  (custom-theme-set-faces
   'onyx

   `(default
     ((t (:foreground "#bdc4a7"
          :background "#0c0c0c"))))

   `(cursor
     ((t (:background "#FFE55C"))))

   `(region
     ((t (:background "#293334"))))

   `(mode-line
     ((t (:foreground "#bdc4a7"
          :background "#293334"))))

   `(mode-line-inactive
     ((t (:foreground "#393D3F"
          :background "#0c0c0c"))))))


(provide-theme 'onyx)
