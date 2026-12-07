
;;; =====================================
;;; C COMPILATION CONFIGURATION
;;; =====================================

(require 'compile)
(require 'cc-mode)

;; Compiler configuration
(defvar my-c-compile-flags
  "-std=c11 -Wall -Wextra -Wpedantic -g"
  "Compiler flags passed to GCC.")

;; Compile current C source file
(defun my-c-compile ()
  "Save and compile the current C source file using GCC."
  (interactive)

  ;; Validate current buffer
  (unless (and buffer-file-name
               (string-equal
                (file-name-extension buffer-file-name)
                "c"))
    (user-error "Current buffer is not a C source file"))

  ;; Save current buffer
  (save-buffer)

  ;; Prepare compilation command
  (let* ((default-directory
          (file-name-directory buffer-file-name))

         (source
          (shell-quote-argument
           (file-name-nondirectory buffer-file-name)))

         (output
          (shell-quote-argument
           (file-name-base buffer-file-name)))

         (command
          (format "gcc %s %s -o %s"
                  my-c-compile-flags
                  source
                  output)))

    ;; Execute compilation
    (compile command)))

;; Compilation settings
(setq compilation-scroll-output 'first-error
      compilation-ask-about-save nil)

;; C mode keybinding
(with-eval-after-load 'cc-mode
  (define-key c-mode-map
    (kbd "C-x c")
    'my-c-compile))
