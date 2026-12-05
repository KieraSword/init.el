(setq f nil)
(setq true t)
(setq false f)
(defun isdigit (ch) (and (>= ch ?0) (<= ch ?9)))
(defun isalpha (ch) (or (and (>= ch ?A) (<= ch ?Z)) (and (>= ch ?a) (<= ch ?z))))
(defun time (&optional tloc) (let ((now (floor (float-time)))) (if tloc (set tloc now)) now))
(defun printf (fmt &rest args) (princ (apply #'format fmt args)))
(defun find-init-file () (interactive) (find-file user-init-file))
(defun eval-init-file () (interactive) (load user-init-file))
(defun russian-roulette () (interactive) (if (= (random 6) 0) (kill-emacs)))
;(define-key menu-bar-tools-menu [russian-tool] '("Russian Roulette" . russian-roulette))
(defun xclip-save () (interactive) (when (use-region-p) (shell-command-on-region (region-beginning) (region-end) "xclip -selection clipboard -d :0")))
(defun xclip-yank () (interactive) (shell-command "xclip -selection clipboard -out -d :0" t))
(defun bash () (interactive) (term "/bin/bash"))
(defun scratch-new () (interactive) (switch-to-buffer (generate-new-buffer "*scratch*")))
(defun region-prefix () (interactive) (let* ((region-text (when (use-region-p) (buffer-substring-no-properties (region-beginning) (region-end))) (keys (read-key-sequence-vector nil t)) (cmd (key-binding keys t))) (if (and region-text cmd) (minibuffer-with-setup-hook (lambda () (insert region-text) (goto-char (point-max))) (call-interactively cmd)) (when cmd (call-interactively cmd))))))
(defalias 'atoi #'string-to-number)
(defalias 'itoa #'number-to-string)
(defmacro $ (var) `(getenv ,(symbol-name var)))
(global-set-key (kbd "C-c w") 'xclip-save)
(global-set-key (kbd "C-c y") 'xclip-yank)
(global-set-key (kbd "C-c m") 'menu-bar-open)
(global-set-key (kbd "C-c k") 'kill-buffer-and-window)
(global-set-key (kbd "C-c v") 'scroll-down-line)
(global-set-key (kbd "C-c g") 'scroll-up-line)
(global-set-key (kbd "C-c u") 'region-prefix)
(global-set-key (kbd "C-c b") 'bash)
(global-set-key (kbd "C-c t") 'term)
(global-set-key (kbd "C-c d") 'dired)
(global-set-key (kbd "C-c p") 'proced)
(global-set-key (kbd "C-c e") 'eww)
(global-set-key (kbd "C-c f") 'find-init-file)
(global-set-key (kbd "C-c s") 'scratch-new)
(global-set-key (kbd "C-c r") 'russian-roulette)
(add-to-list 'auto-mode-alist '("\\.pdf\\'" . doc-view-mode))
(add-to-list 'auto-mode-alist '("\\.cl\\'" . common-lisp-mode))
(windmove-default-keybindings)
(display-time-mode)
(display-battery-mode)
(add-hook 'find-file-hook (lambda () (when (= (random 30000) 0) (unless (y-or-n-p "Are you REALLY sure you want to open that file? Do you know what you're doing? Maybe you'd like to reconsider that?") (kill-buffer)))))
(add-hook 'after-save-hook (lambda () (when (and buffer-file-name (not (file-remote-p buffer-file-name))) (let* ((file (file-truename buffer-file-name)) (dir (file-name-directory file))) (when (zerop (call-process "git" nil nil nil "-C" dir "rev-parse" "--is-inside-work-tree")) (unless (zerop (call-process "git" nil nil nil "-C" dir "diff" "--quiet" "--" file)) (call-process "git" nil nil nil "-C" dir "commit" "-q" "-m" (format-time-string "autocommit %Y-%m-%d %H:%M:%S") "--" file)))))))
(with-eval-after-load 'menu-bar (define-key-after (lookup-key global-map [menu-bar tools Games]) [klondike] '(menu-item "Klondike" klondike :help "Sort cards into foundations") 'gomoku))
(require 'package)
(add-to-list 'package-archives '("melpa" . "https://melpa.org/packages/") t)
(package-initialize)
(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(package-selected-packages
   '(klondike markdown-mode nodejs-repl lua-mode gml-mode csharp-mode php-mode emmet-mode)))
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 )
