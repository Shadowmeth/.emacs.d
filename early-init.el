;;; early-init.el -- Code that should be run before init.el -*- lexical-binding: t; -*-
;;; Commentary:
;;; Code:

;;; Frame: maximized, no title bar.
;; Maximize works across X11, Wayland (including WSLg), and macOS/Windows.
;; Undecorated (no title bar) works on X11 and PGTK/Wayland; on some WMs
;; it's a no-op. We set both via default-frame-alist so new frames inherit.

(add-to-list 'default-frame-alist '(fullscreen . maximized))
(add-to-list 'default-frame-alist '(undecorated . t))

;; The initial frame is created before early-init/init finishes reading
;; default-frame-alist in some Emacs versions. Apply to the current frame
;; too, so the first frame also reflects the settings.
(when (display-graphic-p)
  (set-frame-parameter nil 'fullscreen 'maximized))

(when (featurep 'pgtk)
  (setq pgtk-wait-for-event-timeout 0.00001
        pgtk-use-im-context-on-new-connection nil))

(provide 'early-init)
;;; early-init.el ends here
