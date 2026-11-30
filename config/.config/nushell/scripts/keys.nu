# ZEN — Nushell / Reedline keybindings
# Matches the Helix-style modal editing used by the rest of the system.
#
# Load this file from your Nushell config.nu:
#   source ($nu.config-path | path dirname | path join "keybindings.nu")
#
# This file intentionally keeps Nushell's built-in menu bindings (Tab,
# Shift+Tab, Ctrl+R, F1, etc.) and only changes the line editor mode and
# disables the physical navigation keys, matching your Helix config.

# Use Reedline's Helix-style modal editor.
$env.config.edit_mode = "helix"

# Reset Nushell-added keybindings to their built-in defaults before adding
# this file's overrides. This also makes re-sourcing the file predictable.
$env.config.keybindings = (config default).keybindings

# Keep movement on the home row in normal/select mode.
# In insert mode, h/j/k/l remain ordinary text characters, so the arrow keys
# are disabled there rather than stealing letters from text entry.
$env.config.keybindings ++= [
    # Helix normal mode: no arrow keys or page navigation.
    {
        name: zen_helix_normal_up
        modifier: none
        keycode: Up
        mode: helix_normal
        event: { send: none }
    }
    {
        name: zen_helix_normal_down
        modifier: none
        keycode: Down
        mode: helix_normal
        event: { send: none }
    }
    {
        name: zen_helix_normal_left
        modifier: none
        keycode: Left
        mode: helix_normal
        event: { send: none }
    }
    {
        name: zen_helix_normal_right
        modifier: none
        keycode: Right
        mode: helix_normal
        event: { send: none }
    }
    {
        name: zen_helix_normal_pageup
        modifier: none
        keycode: PageUp
        mode: helix_normal
        event: { send: none }
    }
    {
        name: zen_helix_normal_pagedown
        modifier: none
        keycode: PageDown
        mode: helix_normal
        event: { send: none }
    }

    # Helix select mode: keep the same home-row movement rule.
    {
        name: zen_helix_select_up
        modifier: none
        keycode: Up
        mode: helix_select
        event: { send: none }
    }
    {
        name: zen_helix_select_down
        modifier: none
        keycode: Down
        mode: helix_select
        event: { send: none }
    }
    {
        name: zen_helix_select_left
        modifier: none
        keycode: Left
        mode: helix_select
        event: { send: none }
    }
    {
        name: zen_helix_select_right
        modifier: none
        keycode: Right
        mode: helix_select
        event: { send: none }
    }
    {
        name: zen_helix_select_pageup
        modifier: none
        keycode: PageUp
        mode: helix_select
        event: { send: none }
    }
    {
        name: zen_helix_select_pagedown
        modifier: none
        keycode: PageDown
        mode: helix_select
        event: { send: none }
    }

    # Helix insert mode: disable navigation keys, as in helix/config.toml.
    {
        name: zen_helix_insert_up
        modifier: none
        keycode: Up
        mode: helix_insert
        event: { send: none }
    }
    {
        name: zen_helix_insert_down
        modifier: none
        keycode: Down
        mode: helix_insert
        event: { send: none }
    }
    {
        name: zen_helix_insert_left
        modifier: none
        keycode: Left
        mode: helix_insert
        event: { send: none }
    }
    {
        name: zen_helix_insert_right
        modifier: none
        keycode: Right
        mode: helix_insert
        event: { send: none }
    }
    {
        name: zen_helix_insert_pageup
        modifier: none
        keycode: PageUp
        mode: helix_insert
        event: { send: none }
    }
    {
        name: zen_helix_insert_pagedown
        modifier: none
        keycode: PageDown
        mode: helix_insert
        event: { send: none }
    }
    {
        name: zen_helix_insert_home
        modifier: none
        keycode: Home
        mode: helix_insert
        event: { send: none }
    }
    {
        name: zen_helix_insert_end
        modifier: none
        keycode: End
        mode: helix_insert
        event: { send: none }
    }
]
