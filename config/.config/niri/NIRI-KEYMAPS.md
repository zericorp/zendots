# Niri keyboard map

This map uses a small semantic grammar. Learn the modifier meanings once; the same rules apply across navigation, layout, workspaces, and monitors.

## The grammar

| Pattern | Meaning |
|---|---|
| `Mod + H/J/K/L` | Focus left/down/up/right |
| `Mod + Shift + H/J/K/L` | Move the focused column/window in that direction |
| `Mod + Ctrl + H/J/K/L` | Resize width/height |
| `Mod + Alt + H/J/K/L` | Focus the monitor in that direction |
| `Mod + Shift + Alt + H/J/K/L` | Move the focused column to that monitor |
| `Mod + Ctrl + Alt + H/J/K/L` | Move only the focused window to that monitor |
| `Mod + 1…9` | Focus workspace 1…9 |
| `Mod + Shift + 1…9` | Move the focused column to workspace 1…9 |
| `Mod + Ctrl + 1…9` | Move only the focused window to workspace 1…9 |
| `Mod + U/I` | Focus workspace below/above |
| `Mod + Shift + U/I` | Reorder workspace down/up |
| `Mod + Ctrl + U/I` | Move column to workspace below/above |
| `Mod + Ctrl + Shift + U/I` | Move window to workspace below/above |

`H/L` are horizontal because Niri's main layout is a horizontal strip of columns. `J/K` are vertical because a column can contain stacked windows.

## Everyday keys

| Shortcut | Action |
|---|---|
| `Mod + Return` | Open Foot terminal |
| `Mod + Space` | Open Fuzzel launcher |
| `Mod + E` | Open Dolphin |
| `Mod + P` | Clipboard history |
| `Mod + O` | Overview |
| `Mod + Shift + /` | Niri's important-hotkeys overlay |
| `Mod + Q` | Close focused window |
| `Mod + Tab` / `Mod + Shift + Tab` | Next / previous recent window |
| `Mod + Grave` / `Mod + Shift + Grave` | Cycle recent windows for the same app-id |
| `Mod + BackSpace` | Return to previous workspace |

## Window and column layout

| Shortcut | Action |
|---|---|
| `Mod + F` | Fullscreen window |
| `Mod + Shift + F` | Toggle windowed-fullscreen |
| `Mod + M` | Maximize window to screen edges |
| `Mod + Ctrl + M` | Maximize the column |
| `Mod + Ctrl + F` | Expand column into available width |
| `Mod + C` | Center focused column |
| `Mod + Shift + C` | Center visible columns |
| `Mod + V` | Toggle floating/tiling for focused window |
| `Mod + T` | Switch focus between floating and tiling windows |
| `Mod + W` | Toggle tabbed column display |
| `Mod + [` / `Mod + ]` | Consume/expel window left/right |
| `Mod + ,` / `Mod + .` | Consume window into / expel window from column |
| `Mod + R` / `Mod + Shift + R` | Cycle column-width preset forward / backward |
| `Mod + Ctrl + Shift + R` | Cycle window-height preset |
| `Mod + Ctrl + R` | Reset window height |
| `Mod + Ctrl + H/L` | Shrink/grow column width by 10% |
| `Mod + Ctrl + J/K` | Shrink/grow window height by 10% |
| `Mod + -` / `Mod + =` | Shrink/grow column width |
| `Mod + Shift + -` / `Mod + Shift + =` | Shrink/grow window height |
| `Mod + Shift + O` | Toggle configured window-rule opacity (only applies when a matching opacity rule exists) |

## Monitors

| Shortcut | Action |
|---|---|
| `Mod + N` | Focus next monitor |
| `Mod + Shift + N` | Move focused column to next monitor |
| `Mod + Ctrl + N` | Move focused window to next monitor |
| `Mod + Alt + N` | Move current workspace to next monitor |
| `Mod + Alt + H/J/K/L` | Focus adjacent monitor |
| `Mod + Shift + Alt + H/J/K/L` | Move focused column to adjacent monitor |
| `Mod + Ctrl + Alt + H/J/K/L` | Move focused window to adjacent monitor |

Arrow keys are aliases for the H/J/K/L directional commands. Use whichever feels natural; do not learn two separate systems.

## Screenshots, system, and notifications

| Shortcut | Action |
|---|---|
| `Print` | Interactive screenshot UI |
| `Ctrl + Print` or `Mod + Print` | Screenshot focused screen |
| `Alt + Print` or `Mod + Shift + Print` | Screenshot focused window |
| `Mod + X` | Lock screen with swaylock |
| `Mod + Shift + BackSpace` | Session menu with wlogout |
| `Mod + Shift + Q` | Quit Niri (with its confirmation) |
| `Ctrl + Alt + Delete` | Quit Niri (same confirmation) |
| `Mod + Shift + P` | Power off monitors |
| `Mod + Escape` | Toggle keyboard-shortcut inhibition |
| `Mod + B` | Toggle Waybar |
| `Mod + D` | Toggle Do Not Disturb |
| `Mod + Shift + D` | Dismiss all notifications |

## Media and hardware keys

| Key | Action |
|---|---|
| `XF86AudioRaiseVolume` / `XF86AudioLowerVolume` | Volume up/down by 5% |
| `XF86AudioMute` | Toggle output mute |
| `XF86AudioMicMute` | Toggle microphone mute |
| `XF86AudioPlay` / `XF86AudioPause` | Toggle playback |
| `XF86AudioStop` | Stop playback |
| `XF86AudioPrev` / `XF86AudioNext` | Previous/next track |
| `XF86MonBrightnessUp` / `XF86MonBrightnessDown` | Brightness up/down by 5% |

## Important Niri concepts

- **A column is not a window.** Niri arranges columns horizontally; a column can contain multiple vertically stacked windows or a tabbed stack.
- **Moving a column** moves the whole group. **Moving a window** moves only the focused window out of its current group.
- **Workspace numbers are positional.** Niri workspaces are dynamic; `1…9` refer to the current ordered workspace positions, not permanent named desktops.
- **Focus and move are different.** Plain `Mod + H/J/K/L` changes focus. Adding `Shift` moves the object.
- **Some actions need configuration to have an effect.** For example, opacity toggle only works when the focused window matches a window rule that defines opacity.
- **Version-specific actions are deliberately not guessed.** The dynamic screencast target actions and other newly added actions should only be bound after `niri msg action --help` confirms that your installed build supports them.

## Discover every action supported by your installed Niri

The compositor's own action list is authoritative for the exact version you run:

```sh
niri --version
niri msg action --help
```

The first command reports the version; the second prints the action names and descriptions supported by that installed build. Some actions are parameterized or niche and should stay available through `niri msg action` rather than consuming a permanent shortcut.
