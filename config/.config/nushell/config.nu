$env.config.edit_mode = "helix"
$env.config.buffer_editor = "hx"



let agent = (ssh-agent -c | str trim | lines)


$env.EDITOR = "hx"
$env.VISUAL = "hx"

# Distinct cursor feedback for Helix's three modes.
$env.config.cursor_shape.helix_normal = "block"
$env.config.cursor_shape.helix_select = "block"
$env.config.cursor_shape.helix_insert = "line"

# Keep non-Helix cursor modes untouched if another application changes them.
$env.config.cursor_shape.emacs = "inherit"
$env.config.cursor_shape.vi_insert = "inherit"
$env.config.cursor_shape.vi_normal = "inherit"
$env.config.cursor_shape.vi_visual = "inherit"

# ── Interactive quality of life ────────────────────────────────────────
$env.config.show_banner = false
$env.config.show_hints = true
$env.config.status_line.enable = true
$env.config.status_line.errors = true
$env.config.status_line.signature = true
$env.config.status_line.type = true
$env.config.status_line.preview = true

# Fuzzy matching is convenient for command and path discovery.
$env.config.completions.algorithm = "fuzzy"
$env.config.completions.sort = "smart"
$env.config.completions.case_sensitive = false
$env.config.completions.quick = true
$env.config.completions.partial = true
$env.config.completions.persistent_menus = false
$env.config.completions.use_ls_colors = true
$env.config.completions.cache_size = 256
$env.config.completions.external.enable = true
$env.config.completions.external.max_results = 100

# Preserve Nushell's built-in completion, history, and help menus/keybindings.
# Add custom bindings only when a real conflict-free need appears.

# ── History ────────────────────────────────────────────────────────────
# SQLite gives durable per-command history and works well across sessions.
$env.config.history.file_format = "sqlite"
$env.config.history.max_size = 200000
$env.config.history.sync_on_enter = true
$env.config.history.isolation = false
$env.config.history.ignore_space_prefixed = true

# ── Output and display ─────────────────────────────────────────────────
$env.config.use_ansi_coloring = true
$env.config.float_precision = 4
$env.config.duration_max_unit = "wk"
$env.config.filesize.unit = "binary"
$env.config.filesize.show_unit = true
$env.config.filesize.precision = 1
$env.config.datetime_format.normal = "%Y-%m-%d %H:%M:%S"
$env.config.datetime_format.table = "%Y-%m-%d %H:%M"

$env.config.table.mode = "rounded"
$env.config.table.index_mode = "always"
$env.config.table.show_empty = true
$env.config.table.padding = { left: 1, right: 1 }
$env.config.table.trim.methodology = "wrapping"
$env.config.table.trim.wrapping_try_keep_words = true
$env.config.table.header_on_separator = false
$env.config.table.footer_inheritance = false
$env.config.table.missing_value_symbol = "—"
$env.config.table.batch_duration = 1sec
$env.config.table.stream_page_size = 1000

# ── Errors and safety ──────────────────────────────────────────────────
$env.config.error_style = "fancy"
$env.config.error_lines = 2
$env.config.display_errors.exit_code = false
$env.config.display_errors.termination_signal = true
$env.config.auto_cd_implicit = false

# Keep the default permanent-delete behavior. Nushell's trash support is
# unavailable on Android/iOS builds, so do not pretend this is a safe trash bin.
$env.config.rm.always_trash = false

# Keep `$ans.last` useful but bounded instead of retaining unbounded results.
$env.config.max_last_result_size = 2mb
$env.config.recursion_limit = 100

# ── Terminal integration ───────────────────────────────────────────────
$env.config.bracketed_paste = true
$env.config.ls.use_ls_colors = true
$env.config.ls.clickable_links = true
$env.config.shell_integration.osc2 = true
$env.config.shell_integration.osc7 = true
$env.config.shell_integration.osc8 = true
$env.config.shell_integration.osc133 = true
$env.config.shell_integration.osc633 = true
$env.config.shell_integration.reset_application_mode = true

# Your current terminal reports TERM=xterm-256color, not a Kitty terminal.
# Leave Kitty's keyboard/image protocol disabled to avoid terminal breakage.
$env.config.use_kitty_protocol = false

# Do not probe PATH while every command-line token is highlighted; this is
# intentionally false for a fast, battery-friendly mobile/Proot experience.
$env.config.highlight_resolved_externals = false

# Keep the right prompt on the first line of the two-line ZEN prompt.
$env.config.render_right_prompt_on_last_line = false

# ── Focused TUI defaults ────────────────────────────────────────────────
$env.config.explore.try.reactive = false
$env.config.tui.border_type = "rounded"

# ── Modular configuration ───────────────────────────────────────────────
# These paths are parse-time constants, so they work regardless of the
# directory from which Nushell is started.
source ($nu.default-config-dir | path join "scripts" "theme.nu")
source ($nu.default-config-dir | path join "scripts" "prompt.nu")
source ($nu.default-config-dir | path join "scripts" "command-center.nu")
source ($nu.default-config-dir | path join "scripts" "keys.nu")
