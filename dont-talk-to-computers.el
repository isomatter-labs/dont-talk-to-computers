;;; dont-talk-to-computers.el --- A distinct face for terminal-like buffers  -*- lexical-binding: t; -*-
;;
;; Author: M Cooper Healy
;; URL: https://github.com/isomatter-labs/dont-talk-to-computers
;; Version: 0.1.0
;; Package-Requires: ((emacs "27.1"))
;;
;;; Commentary:
;; Gives terminal-like buffers (vterm, eshell, comint, erc, etc.) a
;; distinct face, so they feel different from your code buffers.
;;
;;; Code:

(defgroup dont-talk-to-computers nil
  "A distinct face for terminal-like buffers."
  :group 'faces)

(defface dont-talk-to-computers-face
  '((default :font "VGA Medium" :height 150))
  "Face applied to terminal-like buffers."
  :group 'dont-talk-to-computers)

(defcustom dont-talk-to-computers-modes
  '(vterm-mode-hook
    comint-mode-hook
    eshell-mode-hook
    erc-mode-hook
    term-mode-hook
    shell-mode-hook)
  "Mode hooks to apply the terminal face to."
  :type '(repeat symbol)
  :group 'dont-talk-to-computers)

(defcustom dont-talk-to-computers-echo-area t
  "Whether to apply the terminal face to the echo area."
  :type 'boolean
  :group 'dont-talk-to-computers)

(defvar-local dont-talk-to-computers--remap-cookie nil
  "Cookie for the face remap in the current buffer.")

(define-minor-mode dont-talk-to-computers-buffer-mode
  "Apply the terminal face to the current buffer."
  :local t
  :init-value nil
  (if dont-talk-to-computers-buffer-mode
      (setq dont-talk-to-computers--remap-cookie
            (face-remap-add-relative 'default 'dont-talk-to-computers-face))
    (when dont-talk-to-computers--remap-cookie
      (face-remap-remove-relative dont-talk-to-computers--remap-cookie)
      (setq dont-talk-to-computers--remap-cookie nil))))

(defun dont-talk-to-computers--apply-echo-area ()
  "Apply the terminal face to the echo area."
  (when-let ((buf (get-buffer " *Echo Area 0*")))
    (with-current-buffer buf
      (setq-local face-remapping-alist
                  '((default dont-talk-to-computers-face))))))

(defun dont-talk-to-computers--remove-echo-area ()
  "Remove the terminal face from the echo area."
  (when-let ((buf (get-buffer " *Echo Area 0*")))
    (with-current-buffer buf
      (setq-local face-remapping-alist nil))))

;;;###autoload
(define-minor-mode dont-talk-to-computers-mode
  "Give terminal-like buffers a distinct face."
  :global t
  :group 'dont-talk-to-computers
  (if dont-talk-to-computers-mode
      (progn
        (dolist (hook dont-talk-to-computers-modes)
          (add-hook hook #'dont-talk-to-computers-buffer-mode))
        (when dont-talk-to-computers-echo-area
          (dont-talk-to-computers--apply-echo-area)))
    (dolist (hook dont-talk-to-computers-modes)
      (remove-hook hook #'dont-talk-to-computers-buffer-mode))
    (when dont-talk-to-computers-echo-area
      (dont-talk-to-computers--remove-echo-area))))

(provide 'dont-talk-to-computers)
;;; dont-talk-to-computers.el ends here
