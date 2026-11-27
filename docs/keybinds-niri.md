# Niri Keybindings

Personal Niri configuration with iNiR integration.

## Modifier keys

| Key | Meaning |
|---|---|
| `Mod` | Super on bare metal, Alt inside nested Niri |
| `Super` | Super key |
| `Ctrl` | Control |
| `Alt` | Alt |
| `Shift` | Shift |

## Session and system

| Shortcut | Action |
|---|---|
| `Mod + Tab` | Toggle Niri overview |
| `Mod + Shift + E` | Quit Niri |
| `Mod + Escape` | Toggle shortcut inhibition |
| `Mod + Shift + O` | Power off monitors |
| `Mod + Shift + Q` | Open session and power menu |
| `Mod + Alt + L` | Lock screen |
| `Mod + Ctrl + Shift + L` | Refocus lock screen |

## iNiR tools

| Shortcut | Action |
|---|---|
| `Super + G` | Toggle floating tools overlay |
| `Mod + Space` | Toggle overview and app search |
| `Mod + V` | Open clipboard history |
| `Mod + Shift + S` | Open region tools |
| `Ctrl + Shift + S` | Open region tools |
| `Mod + Shift + X` | Copy text from region (OCR) |
| `Mod + Shift + A` | Search region with Google Lens |
| `Mod + Shift + R` | Record region with sound |
| `Ctrl + Alt + T` | Open wallpaper selector |
| `Mod + Comma` | Open iNiR settings |
| `Mod + Slash` | Toggle cheatsheet |
| `Mod + Shift + W` | Cycle panel family |
| `Ctrl + Alt + F` | Toggle EasyEffects equalizer |

## Applications

| Shortcut | Action |
|---|---|
| `Mod + T` | Open terminal |
| `Mod + Return` | Open terminal |
| `Super + E` | Open file manager |
| `Super + W` | Open browser |

## Window management

| Shortcut | Action |
|---|---|
| `Mod + Q` | Close window |
| `Mod + D` | Maximize column |
| `Mod + F` | Toggle fullscreen |
| `Mod + A` | Toggle floating / tiling |
| `Mod + Shift + V` | Switch focus between floating and tiled windows |

## Column and window sizing

| Shortcut | Action |
|---|---|
| `Mod + R` | Cycle column width presets (1/3, 1/2, 2/3) |
| `Mod + Ctrl + R` | Reset window height |
| `Mod + C` | Center column |
| `Mod + Minus` | Reduce column width by 10% |
| `Mod + Equal` | Increase column width by 10% |
| `Mod + Shift + Minus` | Reduce window height by 10% |
| `Mod + Shift + Equal` | Increase window height by 10% |
| `Mod + BracketLeft` | Consume or expel window to the left |
| `Mod + BracketRight` | Consume or expel window to the right |

## Focus

| Shortcut | Action |
|---|---|
| `Mod + Left` / `Mod + H` | Focus column left |
| `Mod + Right` / `Mod + L` | Focus column right |
| `Mod + Up` / `Mod + K` | Focus window above |
| `Mod + Down` / `Mod + J` | Focus window below |
| `Mod + Home` | Focus first column |
| `Mod + End` | Focus last column |

## Move windows and columns

| Shortcut | Action |
|---|---|
| `Mod + Shift + Left` / `H` | Move column left |
| `Mod + Shift + Right` / `L` | Move column right |
| `Mod + Shift + Up` / `K` | Move window up |
| `Mod + Shift + Down` / `J` | Move window down |
| `Mod + Ctrl + Home` | Move column to first position |
| `Mod + Ctrl + End` | Move column to last position |

## Monitors

| Shortcut | Action |
|---|---|
| `Mod + Ctrl + Left` | Focus monitor left |
| `Mod + Ctrl + Right` | Focus monitor right |
| `Mod + Ctrl + Up` | Focus monitor above |
| `Mod + Ctrl + Down` | Focus monitor below |
| `Mod + Ctrl + Shift + Left` | Move column to monitor left |
| `Mod + Ctrl + Shift + Right` | Move column to monitor right |
| `Mod + Ctrl + Shift + Up` | Move column to monitor above |
| `Mod + Ctrl + Shift + Down` | Move column to monitor below |

## Workspaces

| Shortcut | Action |
|---|---|
| `Mod + 1` – `9` | Switch to workspace 1–9 |
| `Mod + Ctrl + 1` – `9` | Move column to workspace 1–9 |
| `Mod + Page_Down` | Switch to workspace below |
| `Mod + Page_Up` | Switch to workspace above |
| `Mod + WheelScrollDown` | Switch to workspace below |
| `Mod + WheelScrollUp` | Switch to workspace above |
| `Mod + Ctrl + Page_Down` | Move column to workspace below |
| `Mod + Ctrl + Page_Up` | Move column to workspace above |
| `Mod + Ctrl + WheelScrollDown` | Move column to workspace below |
| `Mod + Ctrl + WheelScrollUp` | Move column to workspace above |
| `Mod + WheelScrollRight` | Focus column right |
| `Mod + WheelScrollLeft` | Focus column left |

## Screenshots

| Shortcut | Action |
|---|---|
| `Print` | Screenshot selection |
| `Ctrl + Print` | Screenshot screen |
| `Mod + Print` | Screenshot screen |
| `Alt + Print` | Screenshot window |

## Audio and media

| Shortcut | Action |
|---|---|
| `XF86AudioRaiseVolume` | Increase volume |
| `XF86AudioLowerVolume` | Decrease volume |
| `XF86AudioMute` | Toggle audio mute |
| `XF86AudioMicMute` | Toggle microphone mute |
| `Mod + Shift + M` | Toggle audio mute |
| `Ctrl + Mod + Space` | Play / pause |
| `Mod + Shift + P` | Play / pause |
| `Mod + Alt + N` | Next track |
| `Mod + Shift + N` | Next track |
| `Mod + Alt + P` | Previous track |
| `Mod + Shift + B` | Previous track |
| `XF86AudioPlay` / `XF86AudioPause` | Play / pause |
| `XF86AudioNext` | Next track |
| `XF86AudioPrev` | Previous track |

## Brightness

| Shortcut | Action |
|---|---|
| `XF86MonBrightnessUp` | Increase screen brightness |
| `XF86MonBrightnessDown` | Decrease screen brightness |

## Window switcher

| Shortcut | Action |
|---|---|
| `Alt + Tab` | Next window |
| `Alt + Shift + Tab` | Previous window |

---

Configuration source: `dotfiles/niri/config.d/70-binds.kdl`.
