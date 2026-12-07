
;; =====================================
;; APPEARANCE CONFIGURATION
;; =====================================

;; Display line numbers
(global-display-line-numbers-mode 1)

;; Default font and background
(set-face-attribute 'default nil
                    :foreground "#D8DEE9"
                    :background "#252638"
                    :height 140)

;; Line numbers
(set-face-attribute 'line-number nil
                    :foreground "#D8DEE9")

;; Current line number
(set-face-attribute 'line-number-current-line nil
                    :foreground "green"
                    :weight 'bold)

;; Highlight current line
(global-hl-line-mode 1)

(set-face-attribute 'hl-line nil
                    :background "#353D4B")
;; Cursor
(set-face-attribute 'cursor nil
                    :background "#EBCB8B")

;; Syntax highlighting
(global-font-lock-mode 1)

;; Comments
(set-face-attribute 'font-lock-comment-face nil
                    :foreground "#8892A5"
                    :slant 'italic)

;; Keywords
(set-face-attribute 'font-lock-keyword-face nil
                    :foreground "#81A1C1"
                    :weight 'bold)

;; Function names
(set-face-attribute 'font-lock-function-name-face nil
                    :foreground "#88C0D0")

;; Strings
(set-face-attribute 'font-lock-string-face nil
                    :foreground "#A3BE8C")

;; Constants
(set-face-attribute 'font-lock-constant-face nil
                    :foreground "#B48EAD")

;; Variables
(set-face-attribute 'font-lock-variable-name-face nil
                    :foreground "#D8DEE9")

;; Types
(set-face-attribute 'font-lock-type-face nil
                    :foreground "#8FBCBB")

;; Matching parentheses
(show-paren-mode 1)

(set-face-attribute 'show-paren-match nil
                    :background "#414258"
                    :foreground "#D5D5E2"
                    :weight 'bold)
