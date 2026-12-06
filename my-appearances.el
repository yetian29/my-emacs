;; Display line numbers
(global-display-line-numbers-mode 1)

;; Default font and background
(set-face-attribute 'default nil
                    :foreground "white"
                    :background "black"
                    :height 140)

;; Current line number color
(set-face-attribute 'line-number-current-line nil
                    :foreground "green")
