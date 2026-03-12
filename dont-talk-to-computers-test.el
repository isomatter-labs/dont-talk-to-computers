;;; dont-talk-to-computers-test.el --- Tests for dont-talk-to-computers  -*- lexical-binding: t; -*-
;;
;;; Code:

(require 'ert)
(require 'dont-talk-to-computers)

(ert-deftest dttc-buffer-mode-applies-face ()
  "Buffer mode should remap the default face."
  (with-temp-buffer
    (dont-talk-to-computers-buffer-mode 1)
    (should dont-talk-to-computers--remap-cookie)
    (dont-talk-to-computers-buffer-mode -1)))

(ert-deftest dttc-buffer-mode-removes-face ()
  "Disabling buffer mode should remove the remap."
  (with-temp-buffer
    (dont-talk-to-computers-buffer-mode 1)
    (dont-talk-to-computers-buffer-mode -1)
    (should-not dont-talk-to-computers--remap-cookie)))

(ert-deftest dttc-global-mode-installs-hooks ()
  "Global mode should add hooks for configured modes."
  (unwind-protect
      (progn
        (dont-talk-to-computers-mode 1)
        (dolist (hook dont-talk-to-computers-modes)
          (should (memq #'dont-talk-to-computers-buffer-mode
                        (symbol-value hook)))))
    (dont-talk-to-computers-mode -1)))

(ert-deftest dttc-global-mode-removes-hooks ()
  "Disabling global mode should remove hooks."
  (dont-talk-to-computers-mode 1)
  (dont-talk-to-computers-mode -1)
  (dolist (hook dont-talk-to-computers-modes)
    (should-not (memq #'dont-talk-to-computers-buffer-mode
                      (symbol-value hook)))))

(ert-deftest dttc-custom-variables-exist ()
  "Customization variables should be defined."
  (should (custom-variable-p 'dont-talk-to-computers-modes))
  (should (custom-variable-p 'dont-talk-to-computers-echo-area)))

(ert-deftest dttc-face-exists ()
  "The terminal face should be defined."
  (should (facep 'dont-talk-to-computers-face)))

(provide 'dont-talk-to-computers-test)
;;; dont-talk-to-computers-test.el ends here
