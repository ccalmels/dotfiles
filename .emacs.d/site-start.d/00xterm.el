;;; Xterm support (wheel)
(defun cc/mouse-setup (&optional frame)
  (unless (display-graphic-p frame)
    (xterm-mouse-mode -1)
    (xterm-mouse-mode 1)
    (mouse-wheel-mode 1)))

(add-hook 'after-make-frame-functions 'cc/mouse-setup)
(add-hook 'tty-setup-hook 'cc/mouse-setup)
