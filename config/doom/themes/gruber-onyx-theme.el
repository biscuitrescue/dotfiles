;;; gruber-onyx-theme.el -*- lexical-binding: t; -*-

(require 'autothemer)

(autothemer-deftheme
 gruber-onyx
 "A Gruber-Darker inspired theme with Onyx package coverage."

 ((((class color) (min-colors #xFFFFFF)))

  ;; ─────────────────────────────────────────────
  ;; Palette
  ;; ─────────────────────────────────────────────

  (gruber-onyx-bg           "#181818")
  (gruber-onyx-bg-alt       "#202020")
  (gruber-onyx-graphite     "#282828")
  (gruber-onyx-sel-bg       "#303030")
  (gruber-onyx-sel-fg       "#f4f4f4")

  (gruber-onyx-fg           "#e4e4ef")
  (gruber-onyx-fg-alt       "#f4f4f4")
  (gruber-onyx-muted        "#928374")
  (gruber-onyx-grey         "#4a4548")

  (gruber-onyx-black        "#181818")
  (gruber-onyx-white        "#e4e4ef")
  (gruber-onyx-white-alt    "#f4f4f4")

  (gruber-onyx-red          "#f43841")
  (gruber-onyx-red-alt      "#ff4f59")

  (gruber-onyx-green        "#73c936")
  (gruber-onyx-green-alt    "#8bd450")

  (gruber-onyx-yellow       "#ffdd33")
  (gruber-onyx-yellow-alt   "#e7c547")

  (gruber-onyx-blue         "#96a6c8")
  (gruber-onyx-blue-alt     "#a5b4d4")

  (gruber-onyx-magenta      "#9e95c7")
  (gruber-onyx-magenta-alt  "#b0a7d8")

  (gruber-onyx-cyan         "#95e5e5")
  (gruber-onyx-cyan-alt     "#a8eeee")

  (gruber-onyx-orange       "#cc8c3c")
  (gruber-onyx-url          "#96a6c8")

  ;; ────────────────────────────────────────────
  ;; Terminal / ANSI palette
  ;;
  ;; Kept separate from the semantic editor palette,
  ;; following the way Doom themes distinguish their
  ;; base colors from terminal colors.
  ;; ────────────────────────────────────────────

  (gruber-onyx-term-black          "#181818")
  (gruber-onyx-term-red            "#f43841")
  (gruber-onyx-term-green          "#73c936")
  (gruber-onyx-term-yellow         "#ffdd33")
  (gruber-onyx-term-blue           "#96a6c8")
  (gruber-onyx-term-magenta        "#9e95c7")
  (gruber-onyx-term-cyan           "#95e5e5")
  (gruber-onyx-term-white          "#e4e4ef")

  (gruber-onyx-term-bright-black   "#4a4548")
  (gruber-onyx-term-bright-red     "#ff4f59")
  (gruber-onyx-term-bright-green   "#8bd450")
  (gruber-onyx-term-bright-yellow  "#e7c547")
  (gruber-onyx-term-bright-blue    "#a5b4d4")
  (gruber-onyx-term-bright-magenta "#b0a7d8")
  (gruber-onyx-term-bright-cyan    "#a8eeee")
  (gruber-onyx-term-bright-white   "#f4f4f4"))

 ;; ─────────────────────────────────────────────
 ;; Faces
 ;; ─────────────────────────────────────────────

 ((default
   (:foreground gruber-onyx-fg
    :background gruber-onyx-bg))

  ;; ────────────────────────────────────────────
  ;; Basic Emacs
  ;; ────────────────────────────────────────────

  (cursor
   (:background gruber-onyx-yellow))

  (region
   (:background gruber-onyx-sel-bg
    :foreground gruber-onyx-sel-fg))

  (highlight
   (:background gruber-onyx-graphite
    :foreground gruber-onyx-fg))

  (hl-line
   (:background gruber-onyx-bg-alt
    :extend t))

  (fringe
   (:background gruber-onyx-bg))

  (shadow
   (:foreground gruber-onyx-muted))

  (vertical-border
   (:foreground gruber-onyx-grey))

  (link
   (:foreground gruber-onyx-url
    :underline t))

  (link-visited
   (:foreground gruber-onyx-magenta
    :underline t))

  (button
   (:foreground gruber-onyx-blue
    :underline t))

  (error
   (:foreground gruber-onyx-red
    :weight 'bold))

  (warning
   (:foreground gruber-onyx-yellow
    :weight 'bold))

  (success
   (:foreground gruber-onyx-green
    :weight 'bold))

  ;; ────────────────────────────────────────────
  ;; Line numbers
  ;; ────────────────────────────────────────────

  (line-number
   (:foreground gruber-onyx-grey
    :background gruber-onyx-bg))

  (line-number-current-line
   (:foreground gruber-onyx-fg
    :background gruber-onyx-bg-alt))

  ;; ────────────────────────────────────────────
  ;; Font Lock
  ;; ────────────────────────────────────────────

  (font-lock-comment-face
   (:foreground gruber-onyx-orange
    :slant 'italic))

  (font-lock-doc-face
   (:foreground gruber-onyx-orange
    :slant 'italic))

  (font-lock-keyword-face
   (:foreground gruber-onyx-yellow
    :weight 'bold))

  (font-lock-builtin-face
   (:foreground gruber-onyx-fg))

  (font-lock-function-name-face
   (:foreground gruber-onyx-blue
    :weight 'bold))

  (font-lock-function-call-face
   (:foreground gruber-onyx-blue))

  (font-lock-type-face
   (:foreground gruber-onyx-fg))

  (font-lock-constant-face
   (:foreground gruber-onyx-fg))

  (font-lock-variable-name-face
   (:foreground gruber-onyx-fg))

  (font-lock-variable-use-face
   (:foreground gruber-onyx-fg))

  (font-lock-string-face
   (:foreground gruber-onyx-green))

  (font-lock-preprocessor-face
   (:foreground gruber-onyx-yellow
    :weight 'bold))

  (font-lock-negation-char-face
   (:foreground gruber-onyx-yellow
    :weight 'bold))

  (font-lock-warning-face
   (:foreground gruber-onyx-red
    :weight 'bold))

  ;; ────────────────────────────────────────────
  ;; Tree-sitter
  ;; ────────────────────────────────────────────

  (tree-sitter-hl-face:comment
   (:foreground gruber-onyx-orange
    :slant 'italic))

  (tree-sitter-hl-face:keyword
   (:foreground gruber-onyx-yellow
    :weight 'bold))

  (tree-sitter-hl-face:function
   (:foreground gruber-onyx-blue
    :weight 'bold))

  (tree-sitter-hl-face:function.call
   (:foreground gruber-onyx-blue))

  (tree-sitter-hl-face:string
   (:foreground gruber-onyx-green))

  (tree-sitter-hl-face:type
   (:foreground gruber-onyx-fg))

  (tree-sitter-hl-face:type.builtin
   (:foreground gruber-onyx-fg))

  (tree-sitter-hl-face:type.parameter
   (:foreground gruber-onyx-fg))

  (tree-sitter-hl-face:type.definition
   (:foreground gruber-onyx-fg))

  (tree-sitter-hl-face:constructor
   (:foreground gruber-onyx-fg))

  (tree-sitter-hl-face:variable
   (:foreground gruber-onyx-fg))

  (tree-sitter-hl-face:variable.builtin
   (:foreground gruber-onyx-fg))

  (tree-sitter-hl-face:constant
   (:foreground gruber-onyx-fg))

  (tree-sitter-hl-face:constant.builtin
   (:foreground gruber-onyx-fg))

  (tree-sitter-hl-face:property
   (:foreground gruber-onyx-fg))

  (tree-sitter-hl-face:operator
   (:foreground gruber-onyx-fg))

  (tree-sitter-hl-face:punctuation
   (:foreground gruber-onyx-fg))

  (tree-sitter-hl-face:escape
   (:foreground gruber-onyx-yellow))

  (tree-sitter-hl-face:label
   (:foreground gruber-onyx-fg))

  ;; ────────────────────────────────────────────
  ;; Search
  ;; ────────────────────────────────────────────

  (isearch
   (:background gruber-onyx-yellow
    :foreground gruber-onyx-bg
    :weight 'bold))

  (isearch-fail
   (:background gruber-onyx-red
    :foreground gruber-onyx-white-alt))

  (lazy-highlight
   (:background gruber-onyx-graphite
    :foreground gruber-onyx-fg))

  (match
   (:background gruber-onyx-graphite
    :foreground gruber-onyx-yellow
    :weight 'bold))

  ;; ────────────────────────────────────────────
  ;; Vertico
  ;; ────────────────────────────────────────────

  (vertico-current
   (:background gruber-onyx-sel-bg
    :foreground gruber-onyx-fg-alt))

  (vertico-group-title
   (:foreground gruber-onyx-muted
    :weight 'bold))

  (vertico-group-separator
   (:foreground gruber-onyx-grey))

  ;; ────────────────────────────────────────────
  ;; Orderless
  ;; ────────────────────────────────────────────

  (orderless-match-face-0
   (:foreground gruber-onyx-yellow
    :weight 'bold))

  (orderless-match-face-1
   (:foreground gruber-onyx-blue))

  (orderless-match-face-2
   (:foreground gruber-onyx-green))

  (orderless-match-face-3
   (:foreground gruber-onyx-magenta))

  ;; ────────────────────────────────────────────
  ;; Marginalia
  ;; ────────────────────────────────────────────

  (marginalia-documentation
   (:foreground gruber-onyx-muted))

  (marginalia-size
   (:foreground gruber-onyx-muted))

  (marginalia-file-name
   (:foreground gruber-onyx-fg))

  (marginalia-mode
   (:foreground gruber-onyx-blue))

  (marginalia-date
   (:foreground gruber-onyx-muted))

  (marginalia-modified
   (:foreground gruber-onyx-orange))

  (marginalia-type
   (:foreground gruber-onyx-blue))

  (marginalia-value
   (:foreground gruber-onyx-green))

  ;; ────────────────────────────────────────────
  ;; Corfu
  ;; ────────────────────────────────────────────

  (corfu-default
   (:background gruber-onyx-bg-alt
    :foreground gruber-onyx-fg))

  (corfu-current
   (:background gruber-onyx-sel-bg
    :foreground gruber-onyx-fg-alt))

  (corfu-border
   (:background gruber-onyx-bg-alt))

  (corfu-bar
   (:background gruber-onyx-blue))

  (corfu-annotations
   (:foreground gruber-onyx-muted))

  (corfu-deprecated
   (:foreground gruber-onyx-muted
    :strike-through t))

  (corfu-index
   (:foreground gruber-onyx-yellow
    :weight 'bold))

  ;; ────────────────────────────────────────────
  ;; Which-key
  ;; ────────────────────────────────────────────

  (which-key-key-face
   (:foreground gruber-onyx-yellow
    :weight 'bold))

  (which-key-command-description-face
   (:foreground gruber-onyx-fg))

  (which-key-group-description-face
   (:foreground gruber-onyx-blue))

  (which-key-local-map-description-face
   (:foreground gruber-onyx-green))

  (which-key-separator-face
   (:foreground gruber-onyx-muted))

  (which-key-note-face
   (:foreground gruber-onyx-muted))

  ;; ────────────────────────────────────────────
  ;; Dired
  ;; ────────────────────────────────────────────

  (dired-directory
   (:foreground gruber-onyx-blue
    :background gruber-onyx-bg
    :weight 'bold))

  (dired-symlink
   (:foreground gruber-onyx-cyan
    :background gruber-onyx-bg))

  (dired-flagged
   (:foreground gruber-onyx-red
    :background gruber-onyx-bg
    :weight 'bold))

  (dired-marked
   (:foreground gruber-onyx-yellow
    :background gruber-onyx-bg
    :weight 'bold))

  (dired-header
   (:foreground gruber-onyx-blue
    :background gruber-onyx-bg
    :weight 'bold))

  (dired-perm-write
   (:foreground gruber-onyx-green
    :background gruber-onyx-bg))

  ;; ────────────────────────────────────────────
  ;; Diredfl
  ;; ────────────────────────────────────────────

  (diredfl-dir-name
   (:foreground gruber-onyx-blue
    :background gruber-onyx-bg
    :weight 'bold))

  (diredfl-dir-priv
   (:foreground gruber-onyx-blue
    :background gruber-onyx-bg))

  (diredfl-executable-tag
   (:foreground gruber-onyx-green
    :background gruber-onyx-bg))

  (diredfl-read-priv
   (:foreground gruber-onyx-green
    :background gruber-onyx-bg))

  (diredfl-write-priv
   (:foreground gruber-onyx-yellow
    :background gruber-onyx-bg))

  (diredfl-no-priv
   (:foreground gruber-onyx-muted
    :background gruber-onyx-bg))

  (diredfl-date-time
   (:foreground gruber-onyx-muted
    :background gruber-onyx-bg))

  ;; ────────────────────────────────────────────
  ;; Diff / diff-hl
  ;; ────────────────────────────────────────────

  (diff-added
   (:foreground gruber-onyx-green
    :background gruber-onyx-bg))

  (diff-removed
   (:foreground gruber-onyx-red
    :background gruber-onyx-bg))

  (diff-changed
   (:foreground gruber-onyx-yellow
    :background gruber-onyx-bg))

  (diff-header
   (:foreground gruber-onyx-blue
    :background gruber-onyx-bg-alt))

  (diff-file-header
   (:foreground gruber-onyx-fg
    :weight 'bold))

  (diff-hunk-header
   (:foreground gruber-onyx-magenta
    :background gruber-onyx-bg-alt))

  (diff-refine-added
   (:background gruber-onyx-green
    :foreground gruber-onyx-bg))

  (diff-refine-removed
   (:background gruber-onyx-red
    :foreground gruber-onyx-bg))

  (diff-hl-insert
   (:background gruber-onyx-green))

  (diff-hl-delete
   (:background gruber-onyx-red))

  (diff-hl-change
   (:background gruber-onyx-yellow))

  ;; ────────────────────────────────────────────
  ;; Magit
  ;; ────────────────────────────────────────────

  (magit-section-heading
   (:foreground gruber-onyx-yellow
    :weight 'bold))

  (magit-section-highlight
   (:background gruber-onyx-bg-alt))

  (magit-branch-local
   (:foreground gruber-onyx-blue))

  (magit-branch-remote
   (:foreground gruber-onyx-green))

  (magit-branch-current
   (:foreground gruber-onyx-blue
    :weight 'bold))

  (magit-tag
   (:foreground gruber-onyx-yellow))

  (magit-hash
   (:foreground gruber-onyx-muted))

  (magit-diff-added
   (:background gruber-onyx-bg
    :foreground gruber-onyx-green))

  (magit-diff-added-highlight
   (:background gruber-onyx-bg-alt
    :foreground gruber-onyx-green))

  (magit-diff-removed
   (:background gruber-onyx-bg
    :foreground gruber-onyx-red))

  (magit-diff-removed-highlight
   (:background gruber-onyx-bg-alt
    :foreground gruber-onyx-red))

  (magit-diff-context
   (:background gruber-onyx-bg
    :foreground gruber-onyx-muted))

  (magit-diff-context-highlight
   (:background gruber-onyx-bg-alt
    :foreground gruber-onyx-fg))

  (magit-diff-hunk-heading
   (:background gruber-onyx-bg-alt
    :foreground gruber-onyx-magenta))

  (magit-diff-hunk-heading-highlight
   (:background gruber-onyx-graphite
    :foreground gruber-onyx-magenta))

  (magit-log-author
   (:foreground gruber-onyx-blue))

  (magit-log-date
   (:foreground gruber-onyx-muted))

  (magit-process-ok
   (:foreground gruber-onyx-green
    :weight 'bold))

  (magit-process-ng
   (:foreground gruber-onyx-red
    :weight 'bold))

  (magit-signature-good
   (:foreground gruber-onyx-green))

  (magit-signature-bad
   (:foreground gruber-onyx-red))

  ;; ────────────────────────────────────────────
  ;; LSP
  ;; ────────────────────────────────────────────

  (lsp-face-highlight-textual
   (:background gruber-onyx-graphite))

  (lsp-face-highlight-read
   (:background gruber-onyx-graphite))

  (lsp-face-highlight-write
   (:background gruber-onyx-graphite))

  (lsp-ui-doc-background
   (:background gruber-onyx-bg-alt))

  (lsp-ui-peek-peek
   (:background gruber-onyx-bg-alt))

  (lsp-ui-peek-list
   (:background gruber-onyx-bg))

  (lsp-ui-peek-selection
   (:background gruber-onyx-sel-bg))

  (lsp-ui-sideline-code-action
   (:foreground gruber-onyx-yellow))

  (lsp-ui-sideline-current-symbol
   (:foreground gruber-onyx-blue
    :weight 'bold))

  (lsp-ui-sideline-symbol
   (:foreground gruber-onyx-muted))

  ;; ────────────────────────────────────────────
  ;; Flycheck
  ;; ────────────────────────────────────────────

  (flycheck-error
   (:underline (:style 'wave
                :color gruber-onyx-red)))

  (flycheck-warning
   (:underline (:style 'wave
                :color gruber-onyx-yellow)))

  (flycheck-info
   (:underline (:style 'wave
                :color gruber-onyx-blue)))

  (flycheck-fringe-error
   (:foreground gruber-onyx-red))

  (flycheck-fringe-warning
   (:foreground gruber-onyx-yellow))

  (flycheck-fringe-info
   (:foreground gruber-onyx-blue))

  ;; ────────────────────────────────────────────
  ;; Parentheses
  ;; ────────────────────────────────────────────

  (show-paren-match
   (:background gruber-onyx-graphite
    :foreground gruber-onyx-yellow
    :weight 'bold))

  (show-paren-mismatch
   (:background gruber-onyx-red
    :foreground gruber-onyx-white-alt
    :weight 'bold))

  ;; ────────────────────────────────────────────
  ;; Org
  ;; ────────────────────────────────────────────

  (org-level-1
   (:foreground gruber-onyx-yellow
    :weight 'bold))

  (org-level-2
   (:foreground gruber-onyx-blue
    :weight 'bold))

  (org-level-3
   (:foreground gruber-onyx-green
    :weight 'bold))

  (org-level-4
   (:foreground gruber-onyx-magenta
    :weight 'bold))

  (org-level-5
   (:foreground gruber-onyx-cyan
    :weight 'bold))

  (org-level-6
   (:foreground gruber-onyx-orange
    :weight 'bold))

  (org-level-7
   (:foreground gruber-onyx-fg
    :weight 'bold))

  (org-level-8
   (:foreground gruber-onyx-fg
    :weight 'bold))

  (org-document-title
   (:foreground gruber-onyx-yellow
    :weight 'bold
    :height 1.3))

  (org-document-info
   (:foreground gruber-onyx-blue))

  (org-code
   (:foreground gruber-onyx-green))

  (org-verbatim
   (:foreground gruber-onyx-green))

  (org-block
   (:background gruber-onyx-bg-alt))

  (org-block-begin-line
   (:foreground gruber-onyx-muted
    :background gruber-onyx-bg-alt))

  (org-block-end-line
   (:foreground gruber-onyx-muted
    :background gruber-onyx-bg-alt))

  (org-quote
   (:foreground gruber-onyx-muted
    :slant 'italic))

  (org-link
   (:foreground gruber-onyx-url
    :underline t))

  (org-todo
   (:foreground gruber-onyx-red
    :weight 'bold))

  (org-done
   (:foreground gruber-onyx-green
    :weight 'bold))

  (org-date
   (:foreground gruber-onyx-blue
    :underline t))

  (org-tag
   (:foreground gruber-onyx-magenta))

  (org-checkbox
   (:foreground gruber-onyx-yellow
    :weight 'bold))

  (org-table
   (:foreground gruber-onyx-cyan))

  (org-warning
   (:foreground gruber-onyx-red
    :weight 'bold))

  ;; ────────────────────────────────────────────
  ;; Modeline
  ;; ────────────────────────────────────────────

  (mode-line
   (:foreground gruber-onyx-fg
    :background gruber-onyx-bg-alt))

  (mode-line-inactive
   (:foreground gruber-onyx-muted
    :background gruber-onyx-bg))

  (mode-line-buffer-id
   (:foreground gruber-onyx-yellow
    :weight 'bold))

  (mode-line-emphasis
   (:foreground gruber-onyx-blue
    :weight 'bold))

  (mode-line-highlight
   (:foreground gruber-onyx-green))

  ;; ────────────────────────────────────────────
  ;; Doom Modeline
  ;; ────────────────────────────────────────────

  (doom-modeline-bar
   (:background gruber-onyx-blue))

  (doom-modeline-buffer-file
   (:foreground gruber-onyx-fg))

  (doom-modeline-buffer-major-mode
   (:foreground gruber-onyx-blue
    :weight 'bold))

  (doom-modeline-buffer-modified
   (:foreground gruber-onyx-yellow
    :weight 'bold))

  (doom-modeline-buffer-path
   (:foreground gruber-onyx-muted))

  (doom-modeline-debug
   (:foreground gruber-onyx-red))

  (doom-modeline-info
   (:foreground gruber-onyx-green))

  (doom-modeline-lsp-error
   (:foreground gruber-onyx-red))

  (doom-modeline-lsp-running
   (:foreground gruber-onyx-yellow))

  (doom-modeline-lsp-success
   (:foreground gruber-onyx-green))

  (doom-modeline-lsp-warning
   (:foreground gruber-onyx-yellow))

  (doom-modeline-project-dir
   (:foreground gruber-onyx-yellow
    :weight 'bold))

  ;; ────────────────────────────────────────────
  ;; Meow
  ;; ────────────────────────────────────────────

  (meow-normal-indicator
   (:foreground gruber-onyx-blue
    :weight 'bold))

  (meow-insert-indicator
   (:foreground gruber-onyx-green
    :weight 'bold))

  (meow-motion-indicator
   (:foreground gruber-onyx-yellow
    :weight 'bold))

  (meow-keypad-indicator
   (:foreground gruber-onyx-magenta
    :weight 'bold))

  (meow-beacon-indicator
   (:foreground gruber-onyx-red
    :weight 'bold))

  ;; ────────────────────────────────────────────
  ;; ANSI / Ghostel
  ;; ────────────────────────────────────────────
  ;;
  ;; Ghostel's 16 terminal colors inherit from Emacs'
  ;; ansi-color-* faces.  ghostel-default provides the
  ;; terminal's default foreground/background.
  ;;
  ;; Keep this separate from the editor semantic palette:
  ;; terminal ANSI colors should be vivid enough to remain
  ;; distinguishable in shells and TUIs while retaining the
  ;; muted Gruber Onyx character.

  ;; Default Ghostel terminal surface
  (ghostel-default
   (:foreground gruber-onyx-fg
    :background gruber-onyx-bg))

  ;; Normal ANSI colors
  (ansi-color-black
   (:foreground gruber-onyx-term-black
    :background gruber-onyx-term-black))

  (ansi-color-red
   (:foreground gruber-onyx-term-red
    :background gruber-onyx-term-red))

  (ansi-color-green
   (:foreground gruber-onyx-term-green
    :background gruber-onyx-term-green))

  (ansi-color-yellow
   (:foreground gruber-onyx-term-yellow
    :background gruber-onyx-term-yellow))

  (ansi-color-blue
   (:foreground gruber-onyx-term-blue
    :background gruber-onyx-term-blue))

  (ansi-color-magenta
   (:foreground gruber-onyx-term-magenta
    :background gruber-onyx-term-magenta))

  (ansi-color-cyan
   (:foreground gruber-onyx-term-cyan
    :background gruber-onyx-term-cyan))

  (ansi-color-white
   (:foreground gruber-onyx-term-white
    :background gruber-onyx-term-white))

  ;; Bright ANSI colors
  (ansi-color-bright-black
   (:foreground gruber-onyx-term-bright-black
    :background gruber-onyx-term-bright-black))

  (ansi-color-bright-red
   (:foreground gruber-onyx-term-bright-red
    :background gruber-onyx-term-bright-red))

  (ansi-color-bright-green
   (:foreground gruber-onyx-term-bright-green
    :background gruber-onyx-term-bright-green))

  (ansi-color-bright-yellow
   (:foreground gruber-onyx-term-bright-yellow
    :background gruber-onyx-term-bright-yellow))

  (ansi-color-bright-blue
   (:foreground gruber-onyx-term-bright-blue
    :background gruber-onyx-term-bright-blue))

  (ansi-color-bright-magenta
   (:foreground gruber-onyx-term-bright-magenta
    :background gruber-onyx-term-bright-magenta))

  (ansi-color-bright-cyan
   (:foreground gruber-onyx-term-bright-cyan
    :background gruber-onyx-term-bright-cyan))

  (ansi-color-bright-white
   (:foreground gruber-onyx-term-bright-white
    :background gruber-onyx-term-bright-white))

  ;; Terminal text attributes. Ghostel inherits these from
  ;; ansi-color-bold / ansi-color-italic.
  (ansi-color-bold
   (:weight 'bold))

  (ansi-color-italic
   (:slant 'italic))

  ;; ────────────────────────────────────────────
  ;; Tabs
  ;; ────────────────────────────────────────────

  (tab-bar
   (:background gruber-onyx-bg
    :foreground gruber-onyx-muted))

  (tab-bar-tab
   (:background gruber-onyx-bg-alt
    :foreground gruber-onyx-fg
    :weight 'bold))

  (tab-bar-tab-inactive
   (:background gruber-onyx-bg
    :foreground gruber-onyx-muted))

  ;; ────────────────────────────────────────────
  ;; Header line
  ;; ────────────────────────────────────────────

  (header-line
   (:background gruber-onyx-bg
    :foreground gruber-onyx-fg))

  ;; ────────────────────────────────────────────
  ;; Doom Dashboard
  ;; ────────────────────────────────────────────

  (doom-dashboard-banner
   (:foreground gruber-onyx-magenta))

  (doom-dashboard-menu-title
   (:foreground gruber-onyx-yellow
    :weight 'bold))

  (doom-dashboard-menu-desc
   (:foreground gruber-onyx-muted))

  (doom-dashboard-loaded
   (:foreground gruber-onyx-green))

  (doom-dashboard-footer
   (:foreground gruber-onyx-muted
    :slant 'italic))

  ;; ────────────────────────────────────────────
  ;; Tooltip / Widgets
  ;; ────────────────────────────────────────────

  (tooltip
   (:background gruber-onyx-graphite
    :foreground gruber-onyx-fg))

  (widget-field
   (:background gruber-onyx-graphite
    :foreground gruber-onyx-fg))

  (widget-button
   (:foreground gruber-onyx-blue
    :underline t))

  (widget-button-pressed
   (:foreground gruber-onyx-yellow
    :weight 'bold))

  (widget-documentation
   (:foreground gruber-onyx-muted))

  (secondary-selection
   (:background gruber-onyx-graphite
    :foreground gruber-onyx-fg))

  ;; ────────────────────────────────────────────
  ;; Completion
  ;; ────────────────────────────────────────────

  (completions-highlight
   (:background gruber-onyx-sel-bg
    :foreground gruber-onyx-fg))

  (minibuffer-prompt
   (:foreground gruber-onyx-blue
    :weight 'bold))

  ;; ────────────────────────────────────────────
  ;; Compilation
  ;; ────────────────────────────────────────────

  (compilation-error
   (:foreground gruber-onyx-red
    :weight 'bold))

  (compilation-warning
   (:foreground gruber-onyx-yellow
    :weight 'bold))

  (compilation-info
   (:foreground gruber-onyx-green))

  ;; ────────────────────────────────────────────
  ;; Help / Info
  ;; ────────────────────────────────────────────

  (Info-title-1
   (:foreground gruber-onyx-yellow
    :weight 'bold
    :height 1.4))

  (Info-title-2
   (:foreground gruber-onyx-blue
    :weight 'bold
    :height 1.2))

  (Info-title-3
   (:foreground gruber-onyx-green
    :weight 'bold))

  (Info-title-4
   (:foreground gruber-onyx-magenta
    :weight 'bold))

  (help-key-binding
   (:foreground gruber-onyx-yellow
    :weight 'bold))

  ;; ────────────────────────────────────────────
  ;; Eshell
  ;; ────────────────────────────────────────────

  (eshell-prompt
   (:foreground gruber-onyx-blue
    :weight 'bold))

  (eshell-ls-directory
   (:foreground gruber-onyx-blue
    :weight 'bold))

  (eshell-ls-executable
   (:foreground gruber-onyx-green))

  (eshell-ls-symlink
   (:foreground gruber-onyx-cyan))

  (eshell-ls-readonly
   (:foreground gruber-onyx-red))

  (eshell-ls-unreadable
   (:foreground gruber-onyx-muted))

  ;; ────────────────────────────────────────────
  ;; Message
  ;; ────────────────────────────────────────────

  (message-header-name
   (:foreground gruber-onyx-blue))

  (message-header-subject
   (:foreground gruber-onyx-yellow
    :weight 'bold))

  (message-header-to
   (:foreground gruber-onyx-green))

  (message-header-cc
   (:foreground gruber-onyx-green))

  (message-cited-text
   (:foreground gruber-onyx-muted))

  (message-separator
   (:foreground gruber-onyx-grey))

  ;; ────────────────────────────────────────────
  ;; Ibuffer
  ;; ────────────────────────────────────────────

  (ibuffer-title-face
   (:foreground gruber-onyx-yellow
    :weight 'bold))

  (ibuffer-filter-group-name
   (:foreground gruber-onyx-blue
    :weight 'bold))

  (ibuffer-marked-face
   (:foreground gruber-onyx-yellow
    :weight 'bold))

  (ibuffer-deletion-face
   (:foreground gruber-onyx-red
    :weight 'bold))

  ;; ────────────────────────────────────────────
  ;; Calendar
  ;; ────────────────────────────────────────────

  (calendar-today
   (:foreground gruber-onyx-yellow
    :weight 'bold
    :underline t))

  (holiday
   (:foreground gruber-onyx-red))

  ;; ────────────────────────────────────────────
  ;; Outline
  ;; ────────────────────────────────────────────

  (outline-1
   (:foreground gruber-onyx-yellow
    :weight 'bold))

  (outline-2
   (:foreground gruber-onyx-blue
    :weight 'bold))

  (outline-3
   (:foreground gruber-onyx-green
    :weight 'bold))

  (outline-4
   (:foreground gruber-onyx-magenta
    :weight 'bold))

  ;; ────────────────────────────────────────────
  ;; Custom
  ;; ────────────────────────────────────────────

  (custom-state
   (:foreground gruber-onyx-green))

  (custom-variable-tag
   (:foreground gruber-onyx-blue
    :weight 'bold))

  (custom-group-tag
   (:foreground gruber-onyx-yellow
    :weight 'bold))

  (custom-comment
   (:foreground gruber-onyx-muted))

  ;; ────────────────────────────────────────────
  ;; Package menu
  ;; ────────────────────────────────────────────

  (package-name
   (:foreground gruber-onyx-blue
    :weight 'bold))

  (package-description
   (:foreground gruber-onyx-fg))

  (package-status-available
   (:foreground gruber-onyx-green))

  (package-status-installed
   (:foreground gruber-onyx-blue))

  (package-status-held
   (:foreground gruber-onyx-yellow))

  (package-status-new
   (:foreground gruber-onyx-green))

  ;; ────────────────────────────────────────────
  ;; Grep
  ;; ────────────────────────────────────────────

  (grep-heading
   (:foreground gruber-onyx-yellow
    :weight 'bold))

  (grep-match
   (:foreground gruber-onyx-blue
    :weight 'bold))

  (grep-context
   (:foreground gruber-onyx-fg))

  ;; ────────────────────────────────────────────
  ;; Trailing whitespace
  ;; ────────────────────────────────────────────

  (trailing-whitespace
   (:background gruber-onyx-red))

  (escape-glyph
   (:foreground gruber-onyx-yellow
    :weight 'bold))

  (homoglyph
   (:foreground gruber-onyx-red))

  ;; ────────────────────────────────────────────
  ;; URL
  ;; ────────────────────────────────────────────

  (url
   (:foreground gruber-onyx-url
    :underline t))

  (url-visited
   (:foreground gruber-onyx-magenta
    :underline t))

  ;; ────────────────────────────────────────────
  ;; Bookmark
  ;; ────────────────────────────────────────────

  (bookmark-face
   (:foreground gruber-onyx-yellow
    :weight 'bold)))

 ;; ─────────────────────────────────────────────
 ;; Theme variables
 ;; ─────────────────────────────────────────────

 (custom-theme-set-variables
  'gruber-onyx

  `(ansi-color-names-vector
    [,gruber-onyx-term-black
     ,gruber-onyx-term-red
     ,gruber-onyx-term-green
     ,gruber-onyx-term-yellow
     ,gruber-onyx-term-blue
     ,gruber-onyx-term-magenta
     ,gruber-onyx-term-cyan
     ,gruber-onyx-term-white])

  `(pdf-view-midnight-colors
    '(,gruber-onyx-fg . ,gruber-onyx-bg)))

 ;; ─────────────────────────────────────────────
 ;; Terminal frames
 ;; ─────────────────────────────────────────────

 (when (not (display-graphic-p))
   (setq terminal-frame-background-mode 'dark)

   (custom-theme-set-faces
    'gruber-onyx

    `(default
      ((t (:foreground "#e4e4ef"
           :background "#181818"))))

    `(cursor
      ((t (:background "#ffdd33"))))

    `(region
      ((t (:background "#303030"))))

    `(mode-line
      ((t (:foreground "#e4e4ef"
           :background "#202020"))))

    `(mode-line-inactive
      ((t (:foreground "#4a4548"
           :background "#181818")))))))

(provide-theme 'gruber-onyx)
;;; gruber-onyx-theme.el ends here
