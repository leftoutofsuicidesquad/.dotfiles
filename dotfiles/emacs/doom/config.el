
;;; config.el -*- lexical-binding: t; -*-

;; --------------------------------------------------
;; Appearance
;; --------------------------------------------------

(setq doom-font (font-spec :family "JetBrainsMono Nerd Font" :size 13)
      doom-symbol-font (font-spec :family "Symbols Nerd Font Mono"))

(setq doom-theme 'doom-nord)
(setq display-line-numbers-type t)

;; --------------------------------------------------
;; User information
;; --------------------------------------------------

(setq user-full-name "Your Name"
      user-mail-address "your@email.adress")

;; --------------------------------------------------
;; Org Mode
;; --------------------------------------------------

(setq org-directory "~/org/")

(after! org
  ;; Agenda
  (setq org-agenda-files
        '("~/org/schule/aufgaben.org"
          "~/org/schule/termine.org"
          "~/org/privat/aufgaben.org"
          "~/org/projekte/projekte.org"))

  ;; Projektübersicht
  (setq org-agenda-custom-commands
        '(("p" "Projektübersicht"
           ((todo "NEXT"
                  ((org-agenda-overriding-header "Nächste Projektschritte")))
            (todo "TODO"
                  ((org-agenda-overriding-header "Offene Projektaufgaben")))
            (todo "WAIT"
                  ((org-agenda-overriding-header "Wartende Aufgaben")))))

          ("g" "Gesamtübersicht"
           ((agenda ""
                    ((org-agenda-span 7)
                     (org-agenda-start-on-weekday nil)
                     (org-agenda-overriding-header "Termine und Fälligkeiten")))
            (alltodo ""
                     ((org-agenda-overriding-header "Alle offenen Aufgaben")
                      (org-agenda-sorting-strategy '(priority-down))))))))

  ;; Task states
  (setq org-todo-keywords
        '((sequence
           "TODO(t)"
           "NEXT(n)"
           "WAIT(w)"
           "|"
           "DONE(d)"
           "CANCELLED(c)")))

  ;; Log completed tasks
  (setq org-log-done 'time
        org-log-into-drawer t)

  ;; Capture templates
  (setq org-capture-templates
        '(("s" "Schulaufgabe" entry
           (file "~/org/schule/aufgaben.org")
           "* TODO %? [#%^{Priorität|A|B|C}]\n  DEADLINE: %^t\n  %U\n")

          ("p" "Private Aufgabe" entry
           (file "~/org/privat/aufgaben.org")
           "* TODO %? [#%^{Priorität|A|B|C}]\n  DEADLINE: %^t\n  %U\n")

          ("r" "Projektaufgabe" entry
           (file "~/org/projekte/projekte.org")
           "* TODO %? [#%^{Priorität|A|B|C}]\n  DEADLINE: %^t\n  %U\n")

          ("t" "Termin" entry
           (file "~/org/schule/termine.org")
           "* %?\n  %^T\n"))))

(map! :leader
      :desc "Org Capture" "n c" #'org-capture)

;; Org-Roam
;; --------------------------------------------------

(after! org-roam
  (setq org-roam-directory (file-truename "~/org/roam/")
        org-roam-db-location
        (expand-file-name "org-roam.db" org-directory))

  (org-roam-db-autosync-mode 1)

  (setq org-roam-capture-templates
        '(("s" "Schulfach" plain
           "%?"
           :if-new (file+head "schule/${slug}.org"
                              "#+title: ${title}\n#+filetags: :schule:\n\n")
           :unnarrowed t)

          ("l" "Lernzettel" plain
           "* Lernziele\n\n* Zusammenfassung\n\n* Beispiele\n\n* Offene Fragen\n%?"
           :if-new (file+head "schule/${slug}.org"
                              "#+title: ${title}\n#+filetags: :schule:lernzettel:\n\n")
           :unnarrowed t)

          ("b" "Begriff" plain
           "* Definition\n\n* Erklärung\n\n* Beispiele\n%?"
           :if-new (file+head "${slug}.org"
                              "#+title: ${title}\n#+filetags: :begriff:\n\n")
           :unnarrowed t)

          ("p" "Projekt" plain
           "* Ziel\n\n* Umsetzung\n\n* Erkenntnisse\n%?"
           :if-new (file+head "projekte/${slug}.org"
                              "#+title: ${title}\n#+filetags: :projekt:\n\n")
           :unnarrowed t))))

;; --------------------------------------------------
;; PDF Workflow
;; --------------------------------------------------

(defun my/open-pdf ()
  "Open a school PDF with Zathura."
  (interactive)
  (let ((file (read-file-name
               "PDF mit Zathura öffnen: "
               "~/org/schule/" nil t)))
    (start-process "zathura" nil
                   "zathura"
                   (expand-file-name file))))

(defun my/open-pdf-xournal ()
  "Open a school PDF with Xournal++."
  (interactive)
  (let ((file (read-file-name
               "PDF mit Xournal++ öffnen: "
               "~/org/schule/" nil t)))
    (start-process "xournalpp" nil
                   "xournalpp"
                   (expand-file-name file))))

(map! :leader
      :desc "Schul-PDF mit Zathura öffnen" "o p" #'my/open-pdf
      :desc "Schul-PDF mit Xournal++ öffnen" "o x" #'my/open-pdf-xournal)

;; --------------------------------------------------
;; Worksheet Management
;; --------------------------------------------------

(defun my/open-worksheet ()
  "Open an unfinished worksheet with Xournal++."
  (interactive)
  (let ((file (read-file-name
               "Offenes Arbeitsblatt: "
               "~/org/schule/arbeitsblaetter/offen/" nil t)))
    (start-process "xournalpp" nil
                   "xournalpp"
                   (expand-file-name file))))

(defun my/open-finished-worksheet ()
  "Open a finished worksheet with Zathura."
  (interactive)
  (let ((file (read-file-name
               "Bearbeitetes Arbeitsblatt: "
               "~/org/schule/arbeitsblaetter/bearbeitet/" nil t)))
    (start-process "zathura" nil
                   "zathura"
                   (expand-file-name file))))

(defun my/archive-worksheet ()
  "Move a finished worksheet to the bearbeitet directory."
  (interactive)
  (let* ((file (read-file-name
                "Fertiges Arbeitsblatt auswählen: "
                "~/org/schule/arbeitsblaetter/offen/" nil t))
         (destination
          (expand-file-name
           (file-name-nondirectory file)
           "~/org/schule/arbeitsblaetter/bearbeitet/")))
    (rename-file file destination nil)
    (message "Arbeitsblatt verschoben: %s"
             (file-name-nondirectory file))))

(map! :leader
      :desc "Offenes Arbeitsblatt" "o a" #'my/open-worksheet
      :desc "Bearbeitetes Arbeitsblatt" "o b" #'my/open-finished-worksheet
      :desc "Arbeitsblatt archivieren" "o A" #'my/archive-worksheet)

;; --------------------------------------------------
;; Recent Files
;; --------------------------------------------------

(after! recentf
  (setq recentf-max-saved-items 100
        recentf-max-menu-items 20
        recentf-auto-cleanup 'never)
  (recentf-mode 1))

(map! :leader
      :desc "Zuletzt geöffnete Dateien" "f r" #'recentf-open-files)

;; --------------------------------------------------
;; Disroot Mail / mu4e
;; --------------------------------------------------

(after! mu4e
  (setq mu4e-maildir "~/Mail/Disroot"
        mu4e-get-mail-command "mbsync disroot"
        mu4e-update-interval 300

        mu4e-sent-folder "/Sent"
        mu4e-drafts-folder "/Drafts"
        mu4e-trash-folder "/Trash"
        mu4e-refile-folder "/Archive"

        mu4e-maildir-shortcuts
        '(("/INBOX" . ?i)
          ("/Sent" . ?s)
          ("/Drafts" . ?d)
          ("/Trash" . ?t)
          ("/Junk" . ?j))

        message-send-mail-function
        #'message-send-mail-with-sendmail

        sendmail-program "/usr/bin/msmtp"
        message-sendmail-f-is-evil t
        message-sendmail-extra-arguments
        '("--read-envelope-from" "--read-recipients")))


;; --------------------------------------------------
;; Emacs School OS Dashboard
;; --------------------------------------------------

(defun my/dashboard-agenda ()
  (interactive)
  (org-agenda nil "g"))

(defun my/dashboard-projects ()
  (interactive)
  (org-agenda nil "p"))

(defun my/dashboard-insert-button (label command)
  (insert-button label
                 'action (lambda (_button)
                           (call-interactively command))
                 'follow-link t)
  (insert "  "))


(defun my/open-dashboard ()
  (interactive)
  (let ((buffer (get-buffer-create "*School OS*")))
    (with-current-buffer buffer
      (let ((inhibit-read-only t))
        (erase-buffer)

        (insert "\n")
        (insert "              EMACS SCHOOL OS\n")
        (insert "          Dein zentraler Arbeitsbereich\n\n")

        (insert "  ALS NÄCHSTES\n\n")
        (my/dashboard-insert-next-tasks)
          (insert "\n  HEUTE\n\n")
          (my/dashboard-insert-today)

        (insert "\n  ORGANISATION\n\n")
        (my/dashboard-insert-button
         "[ Tagesübersicht ]" #'my/dashboard-agenda)
        (my/dashboard-insert-button
         "[ Projekte ]" #'my/dashboard-projects)
        (my/dashboard-insert-button
         "[ Neue Aufgabe ]" #'org-capture)

        (insert "\n\n  SCHULE & LERNEN\n\n")
        (my/dashboard-insert-button
         "[ Notizen suchen ]" #'org-roam-node-find)
        (my/dashboard-insert-button
         "[ PDF öffnen ]" #'my/open-pdf)
        (my/dashboard-insert-button
         "[ Arbeitsblatt bearbeiten ]" #'my/open-worksheet)

        (insert "\n\n  DATEIEN\n\n")
        (my/dashboard-insert-button
         "[ Zuletzt geöffnet ]" #'recentf-open-files)

        (insert "\n\n  ENTWICKLUNG\n\n")
        (my/dashboard-insert-button
         "[ Projektübersicht ]" #'my/dashboard-projects)

        (insert "\n\n  Willkommen zurück!\n")

        (goto-char (point-min))
        (special-mode)))
    (pop-to-buffer buffer)))


(map! :leader
      :desc "School Dashboard" "n d" #'my/open-dashboard)

(defun my/dashboard-button-action (command _button)
  "Execute COMMAND when a dashboard button is activated."
  (call-interactively command))

(defun my/dashboard-insert-button (label command)
  "Insert a dashboard button for COMMAND."
  (insert-button
   label
   'action (apply-partially #'my/dashboard-button-action command)
   'follow-link t)
  (insert "  "))

(after! eglot
  (add-to-list 'eglot-server-programs
               '(csharp-mode . ("dotnet" "tool" "run" "csharp-ls"))))
