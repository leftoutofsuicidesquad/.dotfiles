# Doom Emacs Keybindings

Personal Doom Emacs configuration for the School OS workflow.

## Leader key

The main Doom Emacs leader key is `SPC`.

`SPC` means pressing the Space key as the leader key.

## School OS dashboard

| Shortcut | Action |
|---|---|
| `SPC n d` | Open School OS dashboard |

Dashboard actions:

| Action | Function |
|---|---|
| Tagesübersicht | Open daily Org agenda |
| Projekte | Open project overview |
| Neue Aufgabe | Create Org capture entry |
| Notizen suchen | Search Org-Roam notes |
| PDF öffnen | Open PDF |
| Arbeitsblatt bearbeiten | Open worksheet |
| Zuletzt geöffnet | Open recent files |
| Projektübersicht | Open project agenda |

## Org mode and task management

| Shortcut | Action |
|---|---|
| `SPC n c` | Open Org capture |

### Capture templates

After opening Org capture with `SPC n c`:

| Key | Capture type |
|---|---|
| `s` | School task |
| `p` | Private task |
| `r` | Project task |
| `t` | Appointment |

### Org agenda

The configured custom agenda commands are:

| Key | Agenda view |
|---|---|
| `g` | General overview with appointments for the next 7 days |
| `p` | Project overview (NEXT / TODO / WAIT) |

These keys are selected from the Org agenda dispatcher.

## Documents and worksheets

| Shortcut | Action |
|---|---|
| `SPC o p` | Open PDF with Zathura |
| `SPC o x` | Open PDF with Xournal++ |
| `SPC o a` | Open current worksheet |
| `SPC o b` | Open edited worksheet |
| `SPC o A` | Archive worksheet |

## Files

| Shortcut | Action |
|---|---|
| `SPC f r` | Open recently accessed files |

## Notes

- The configuration is based on Doom Emacs.
- `SPC` is the Doom leader key.
- The dashboard provides quick access to the School OS functions.
- Org capture and Org agenda are used for school, private tasks and projects.
- Some standard Doom Emacs keybindings are not listed here; this document focuses on custom School OS bindings.

Configuration source: `dotfiles/emacs/doom/config.el`.
