
(defun my-create-newline-previous ()
  "Insert a newline above the current line."
  (interactive)
  (beginning-of-line)
  (newline)
  (forward-line -1)
  (indent-according-to-mode)
  )

(defun my-create-newline-next()
  "Insert a newline below the current line."
  (interactive)
  (end-of-line)
  (newline)
  (indent-according-to-mode)
)

;; Move current line up
(defun my-move-line-up ()
  (interactive)
  (transpose-lines 1)
  (forward-line -2))

;; Move current line down
(defun my-move-line-down ()
  (interactive)
  (forward-line 1)
  (transpose-lines 1)
  (forward-line -1)
)
