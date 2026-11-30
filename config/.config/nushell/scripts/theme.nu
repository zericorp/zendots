let zen_palette = {
    background:           "#06080C"
    background_panel:     "#0B0E14"
    surface:              "#10151E"
    surface_raised:       "#161D29"
    surface_hover:        "#1E2738"
    selection:            "#243B55"
    border:               "#33415C"
    border_subtle:        "#1B2332"
    foreground:           "#E6EDF3"
    foreground_muted:     "#9FB0C4"
    foreground_subtle:    "#6E7F96"
    accent:               "#56D4DD"
    accent_bright:        "#8CE8F0"
    accent_soft:          "#132B33"
    cyan:                 "#56D4DD"
    blue:                 "#79B8FF"
    violet:               "#B392F0"
    magenta:              "#E284D9"
    mint:                 "#56E39F"
    coral:                "#F4A261"
    gold:                 "#F6C15C"
    crimson:              "#F47067"
}

$env.ZEN_THEME = {
    name: "Obsidian Nova"
    version: "1.0.0"
    target: "Nushell 0.117.0"

    palette: $zen_palette

    syntax: {
        keyword:                 $zen_palette.violet
        command:                 $zen_palette.cyan
        external_command:        $zen_palette.foreground
        external_resolved:       $zen_palette.mint
        external_argument:       $zen_palette.foreground_muted
        string:                  $zen_palette.coral
        string_interpolation:    $zen_palette.gold
        raw_string:              $zen_palette.magenta
        variable:                $zen_palette.blue
        variable_declaration:    $zen_palette.accent_bright
        flag:                    $zen_palette.gold
        operator:                $zen_palette.crimson
        pipe:                    $zen_palette.cyan
        redirection:             $zen_palette.crimson
        integer:                 $zen_palette.mint
        float:                   $zen_palette.mint
        boolean:                 $zen_palette.gold
        null:                    $zen_palette.foreground_subtle
        datetime:                $zen_palette.magenta
        filepath:                $zen_palette.blue
        directory:               $zen_palette.accent_bright
        glob:                    $zen_palette.magenta
        range:                   $zen_palette.gold
        binary:                  $zen_palette.violet
        record:                  $zen_palette.blue
        list:                    $zen_palette.cyan
        table:                   $zen_palette.accent_bright
        closure:                 $zen_palette.violet
        block:                   $zen_palette.blue
        signature:               $zen_palette.gold
        match_pattern:           $zen_palette.magenta
        literal:                 $zen_palette.mint
        custom:                  $zen_palette.coral
        invalid:                 $zen_palette.crimson
        matching_bracket:        $zen_palette.gold
    }

    values: {
        bool:                    $zen_palette.gold
        int:                     $zen_palette.mint
        string:                  $zen_palette.foreground
        float:                   $zen_palette.mint
        glob:                    $zen_palette.magenta
        closure:                 $zen_palette.violet
        binary:                  $zen_palette.foreground_muted
        binary_null_char:        $zen_palette.foreground_subtle
        binary_printable:        $zen_palette.cyan
        binary_whitespace:       $zen_palette.gold
        binary_ascii_other:      $zen_palette.violet
        binary_non_ascii:        $zen_palette.coral
        custom:                  $zen_palette.coral
        nothing:                 $zen_palette.foreground_subtle
        datetime:                $zen_palette.magenta
        filesize:                $zen_palette.cyan
        list:                    $zen_palette.blue
        record:                  $zen_palette.violet
        duration:                $zen_palette.gold
        range:                   $zen_palette.gold
        semver:                  $zen_palette.mint
        semver_range:            $zen_palette.magenta
        cell_path:               $zen_palette.blue
        block:                   $zen_palette.foreground_muted
    }

    interface: {
        hint:                        $zen_palette.foreground_subtle
        status_line:                 $zen_palette.foreground_muted
        status_line_error:           $zen_palette.crimson
        search_foreground:           $zen_palette.background
        search_background:           $zen_palette.gold
        selection_foreground:        $zen_palette.foreground
        selection_background:        $zen_palette.selection
        selection_cursor_foreground: $zen_palette.background
        selection_cursor_background: $zen_palette.accent_bright
        table_header:                $zen_palette.cyan
        table_separator:             $zen_palette.border
        table_index:                 $zen_palette.foreground_subtle
        empty_value:                 $zen_palette.foreground_subtle
        whitespace_background:       $zen_palette.surface_raised
        banner_foreground:           $zen_palette.foreground_muted
        banner_highlight_primary:    $zen_palette.cyan
        banner_highlight_secondary:  $zen_palette.violet
        menu_match:                  $zen_palette.gold
        menu_selected_match:         $zen_palette.background
    }

    prompt: {
        directory:        $zen_palette.blue
        path_separator:   $zen_palette.border
        branch:           $zen_palette.violet
        branch_dirty:     $zen_palette.gold
        success:          $zen_palette.mint
        failure:          $zen_palette.crimson
        normal_indicator: $zen_palette.cyan
        insert_indicator: $zen_palette.mint
        select_indicator: $zen_palette.violet
        multiline:        $zen_palette.foreground_subtle
        muted:            $zen_palette.foreground_muted
    }
}

let p = $env.ZEN_THEME.palette
let s = $env.ZEN_THEME.syntax
let v = $env.ZEN_THEME.values
let i = $env.ZEN_THEME.interface

let zen_color_config = {
    foreground: $p.foreground
    background: $p.background
    cursor: $p.accent_bright

    shape_string: { fg: $s.string }
    shape_string_interpolation: { fg: $s.string_interpolation, attr: "b" }
    shape_raw_string: { fg: $s.raw_string }
    shape_record: { fg: $s.record }
    shape_list: { fg: $s.list }
    shape_table: { fg: $s.table, attr: "b" }
    shape_bool: { fg: $s.boolean, attr: "b" }
    shape_int: { fg: $s.integer, attr: "b" }
    shape_float: { fg: $s.float, attr: "b" }
    shape_range: { fg: $s.range }
    shape_binary: { fg: $s.binary }
    shape_datetime: { fg: $s.datetime }
    shape_custom: { fg: $s.custom }
    shape_nothing: { fg: $s.null }
    shape_literal: { fg: $s.literal }
    shape_operator: { fg: $s.operator }
    shape_filepath: { fg: $s.filepath }
    shape_directory: { fg: $s.directory, attr: "b" }
    shape_globpattern: { fg: $s.glob }
    shape_glob_interpolation: { fg: $s.glob }
    shape_garbage: { fg: $p.foreground, bg: $s.invalid, attr: "b" }
    shape_variable: { fg: $s.variable }
    shape_vardecl: { fg: $s.variable_declaration }
    shape_matching_brackets: { fg: $s.matching_bracket, attr: "u" }
    shape_pipe: { fg: $s.pipe, attr: "b" }
    shape_internalcall: { fg: $s.command, attr: "b" }
    shape_external: { fg: $s.external_command }
    shape_external_resolved: { fg: $s.external_resolved, attr: "b" }
    shape_externalarg: { fg: $s.external_argument }
    shape_match_pattern: { fg: $s.match_pattern }
    shape_block: { fg: $s.block, attr: "b" }
    shape_signature: { fg: $s.signature, attr: "b" }
    shape_keyword: { fg: $s.keyword, attr: "b" }
    shape_closure: { fg: $s.closure, attr: "b" }
    shape_redirection: { fg: $s.redirection, attr: "b" }
    shape_flag: { fg: $s.flag, attr: "b" }

    bool: { fg: $v.bool, attr: "b" }
    int: { fg: $v.int }
    string: { fg: $v.string }
    float: { fg: $v.float }
    glob: { fg: $v.glob }
    closure: { fg: $v.closure }
    binary: { fg: $v.binary }
    binary_null_char: { fg: $v.binary_null_char }
    binary_printable: { fg: $v.binary_printable }
    binary_whitespace: { fg: $v.binary_whitespace }
    binary_ascii_other: { fg: $v.binary_ascii_other }
    binary_non_ascii: { fg: $v.binary_non_ascii }
    custom: { fg: $v.custom }
    nothing: { fg: $v.nothing }
    datetime: { fg: $v.datetime }
    filesize: { fg: $v.filesize }
    list: { fg: $v.list }
    record: { fg: $v.record }
    duration: { fg: $v.duration }
    range: { fg: $v.range }
    semver: { fg: $v.semver }
    "semver-range": { fg: $v.semver_range }
    "cell-path": { fg: $v.cell_path }
    block: { fg: $v.block }

    hints: { fg: $i.hint, attr: "i" }
    status_line: { fg: $i.status_line }
    status_line_error: { fg: $i.status_line_error, attr: "b" }
    search_result: { fg: $i.search_foreground, bg: $i.search_background, attr: "b" }
    selection: { fg: $i.selection_foreground, bg: $i.selection_background, attr: "b" }
    selection_cursor: { fg: $i.selection_cursor_foreground, bg: $i.selection_cursor_background, attr: "b" }
    header: { fg: $i.table_header, attr: "b" }
    separator: { fg: $i.table_separator }
    row_index: { fg: $i.table_index }
    empty: { fg: $i.empty_value, attr: "i" }
    leading_trailing_space_bg: { bg: $i.whitespace_background }

    banner_foreground: { fg: $i.banner_foreground }
    banner_highlight1: { fg: $i.banner_highlight_primary, attr: "b" }
    banner_highlight2: { fg: $i.banner_highlight_secondary, attr: "b" }
}

$env.config.color_config = ($env.config.color_config | merge $zen_color_config)

$env.config.tui = ($env.config.tui | merge {
    title_bar: { fg: $p.foreground, bg: $p.surface_raised, attr: "b" }
    status_bar: { fg: $p.foreground_muted, bg: $p.background_panel }
    border: { fg: $p.border }
    border_focused: { fg: $p.accent }
    border_type: "rounded"
    selected: { fg: $p.foreground, bg: $p.selection, attr: "b" }
    header: { fg: $p.cyan, attr: "b" }
    muted: { fg: $p.foreground_subtle }
    highlight: { fg: $p.background, bg: $p.gold, attr: "b" }
    tab_active: { fg: $p.accent_bright, bg: $p.surface, attr: "bu" }
    tab_inactive: { fg: $p.foreground_muted, bg: $p.background_panel }
    progress: { fg: $p.mint }
    button: { fg: $p.foreground, bg: $p.surface_raised, attr: "b" }
    surface: { bg: $p.background_panel }
    backdrop: { bg: $p.background }
})

$env.config.explore = ($env.config.explore | merge {
    selected_cell: { fg: $p.foreground, bg: $p.selection, attr: "b" }
    highlight: { fg: $p.background, bg: $p.gold, attr: "b" }
    status_bar_text: { fg: $p.foreground }
    status_bar_background: { fg: $p.foreground, bg: $p.background_panel }
    command_bar_text: { fg: $p.foreground }
    command_bar_background: { fg: $p.foreground, bg: $p.surface }
    title_bar_text: { fg: $p.foreground, attr: "b" }
    title_bar_background: { fg: $p.foreground, bg: $p.surface_raised }
    status: {
        info: { fg: $p.cyan, attr: "b" }
        success: { fg: $p.background, bg: $p.mint, attr: "b" }
        warn: { fg: $p.background, bg: $p.gold, attr: "b" }
        error: { fg: $p.foreground, bg: $p.crimson, attr: "b" }
    }
})

$env.config.menus = (
    $env.config.menus
    | each {|menu|
        $menu | upsert style ($menu.style | merge {
            text: { fg: $p.foreground }
            selected_text: { fg: $p.background, bg: $p.accent_bright, attr: "b" }
            description_text: { fg: $p.foreground_muted, attr: "i" }
            match_text: { fg: $i.menu_match, attr: "u" }
            selected_match_text: { fg: $i.menu_selected_match, bg: $p.accent, attr: "bu" }
        })
    }
)
