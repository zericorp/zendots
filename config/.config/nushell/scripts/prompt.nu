def prompt-token [section: string, name: string] {
    $env.ZEN_THEME | get $section | get $name
}

def prompt-palette [] {
    {
        background:        (prompt-token palette background)
        background_panel:  (prompt-token palette background_panel)
        surface:           (prompt-token palette surface)
        surface_raised:    (prompt-token palette surface_raised)
        surface_hover:     (prompt-token palette surface_hover)
        selection:         (prompt-token palette selection)
        border:            (prompt-token palette border)
        foreground:        (prompt-token palette foreground)
        foreground_muted:  (prompt-token palette foreground_muted)
        foreground_subtle: (prompt-token palette foreground_subtle)
        accent:            (prompt-token palette accent)
        accent_bright:     (prompt-token palette accent_bright)
        accent_soft:       (prompt-token palette accent_soft)
        cyan:              (prompt-token palette cyan)
        blue:              (prompt-token palette blue)
        violet:            (prompt-token palette violet)
        magenta:           (prompt-token palette magenta)
        mint:              (prompt-token palette mint)
        coral:             (prompt-token palette coral)
        gold:              (prompt-token palette gold)
        crimson:           (prompt-token palette crimson)
        directory:         (prompt-token prompt directory)
        path_separator:    (prompt-token prompt path_separator)
        branch:            (prompt-token prompt branch)
        branch_dirty:      (prompt-token prompt branch_dirty)
        success:           (prompt-token prompt success)
        failure:           (prompt-token prompt failure)
        normal_indicator:  (prompt-token prompt normal_indicator)
        insert_indicator:  (prompt-token prompt insert_indicator)
        select_indicator:  (prompt-token prompt select_indicator)
        multiline:         (prompt-token prompt multiline)
        muted:             (prompt-token prompt muted)
    }
}

def prompt-capsule [content: string, foreground: string, background: string] {
    let cap = (ansi --escape {fg: $background})
    let face = (ansi --escape {fg: $foreground, bg: $background, attr: "b"})
    $"($cap)($face)($content)(ansi reset)($cap)(ansi reset)"
}

# Show only two path capsules:
#   1. Home/root marker + the nearest parent directory (full name)
#   2. The current directory (full name)
# All earlier ancestors are intentionally hidden to keep the prompt compact.
def prompt-location-segment [] {
    let p = (prompt-palette)
    let current = $env.PWD
    let home = $nu.home-dir

    if $current == $home {
        (prompt-capsule "  ⌂ HOME  " $p.accent_bright $p.surface_raised)
    } else if ($current | str starts-with $"($home)/") {
        let relative = ($current | path relative-to $home)
        let parts = ($relative | path split | where {|part| $part != "" and $part != "/"})
        let count = ($parts | length)
        let current_name = ($parts | get ($count - 1))

        let parent_name = if $count > 1 {
            ($parts | get ($count - 2))
        } else {
            "HOME"
        }

        let parent_label = if $parent_name == "HOME" {
            "  ⌂ HOME  "
        } else {
            $"  ⌂ ($parent_name)  "
        }

        let parent_segment = (prompt-capsule $parent_label $p.foreground_muted $p.surface_raised)
        let current_segment = (prompt-capsule $"  ($current_name)  " $p.background $p.directory)

        ([$parent_segment, $current_segment] | str join " ")
    } else if $current == "/" {
        (prompt-capsule "  ⌖ ROOT  " $p.accent_bright $p.surface_raised)
    } else {
        let current_name = ($current | path basename)
        let parent_path = ($current | path dirname)
        let parent_name = if $parent_path == "/" {
            "ROOT"
        } else {
            ($parent_path | path basename)
        }

        let parent_label = if $parent_name == "ROOT" {
            "  ⌖ ROOT  "
        } else {
            $"  ⌖ ($parent_name)  "
        }

        let parent_segment = (prompt-capsule $parent_label $p.foreground_muted $p.surface_raised)
        let current_segment = (prompt-capsule $"  ($current_name)  " $p.background $p.directory)

        ([$parent_segment, $current_segment] | str join " ")
    }
}

def prompt-jj-state [] {
    let template = 'change_id.short(8) ++ "\t" ++ local_bookmarks().map(|bookmark| bookmark.name()).join(",") ++ "\t" ++ diff().files().len() ++ "\t" ++ conflicted_files().len() ++ "\t" ++ if(divergent, "1", "0") ++ "\t" ++ if(empty, "1", "0") ++ "\t" ++ description.first_line().replace("\t", " ") ++ "\t~'

    let result = (try {
        ^jj log --no-graph --color never -r @ -T $template | complete
    } catch {
        null
    })

    if $result == null {
        null
    } else if $result.exit_code != 0 {
        null
    } else {
        let output = ($result.stdout | str trim)
        let fields = ($output | split row (char tab))

        if ($fields | length) < 8 {
            null
        } else {
            let changed = (try { $fields | get 2 | into int } catch { 0 })
            let conflicted = (try { $fields | get 3 | into int } catch { 0 })
            let divergent = (($fields | get 4) == "1")
            let empty = (($fields | get 5) == "1")
            let title = ($fields | get 6 | default "")

            {
                change_id: ($fields | get 0)
                bookmarks: ($fields | get 1)
                changed: $changed
                conflicted: $conflicted
                divergent: $divergent
                empty: $empty
                title: $title
            }
        }
    }
}

def prompt-jj-segments [] {
    let p = (prompt-palette)
    let state = (prompt-jj-state)

    if $state == null {
        []
    } else {
        let change = (prompt-capsule $"  󰜘 @ ($state.change_id)  " $p.background $p.branch)

        let bookmark = if $state.bookmarks == "" {
            ""
        } else {
            let label = ($state.bookmarks | str substring --grapheme-clusters 0..26)
            (prompt-capsule $"   ($label)  " $p.magenta $p.surface_raised)
        }

        let working = if $state.changed > 0 {
            (prompt-capsule $"   ($state.changed)  " $p.background $p.branch_dirty)
        } else if $state.empty {
            (prompt-capsule "   clean  " $p.background $p.success)
        } else {
            (prompt-capsule "  ◌ no diff  " $p.foreground_muted $p.surface)
        }

        let conflict = if $state.conflicted > 0 {
            (prompt-capsule $"  󰅖 ($state.conflicted)  " $p.background $p.failure)
        } else {
            ""
        }

        let divergence = if $state.divergent {
            (prompt-capsule "  󰇮 divergent  " $p.background $p.coral)
        } else {
            ""
        }

        let title = if $state.title == "" {
            ""
        } else {
            let short_title = ($state.title | str substring --grapheme-clusters 0..32)
            (prompt-capsule $"   ($short_title)  " $p.foreground $p.surface)
        }

        [$change, $bookmark, $working, $conflict, $divergence, $title]
            | where {|segment| $segment != ""}
    }
}

def prompt-project-segment [] {
    let p = (prompt-palette)
    let cwd = $env.PWD

    let bun = (($cwd | path join "bun.lock") | path exists) or (($cwd | path join "bun.lockb") | path exists)
    let deno = (($cwd | path join "deno.json") | path exists) or (($cwd | path join "deno.jsonc") | path exists)
    let node = (($cwd | path join "package.json") | path exists)
    let rust = (($cwd | path join "Cargo.toml") | path exists)
    let python = (($cwd | path join "pyproject.toml") | path exists) or (($cwd | path join "requirements.txt") | path exists)
    let go = (($cwd | path join "go.mod") | path exists)
    let php = (($cwd | path join "composer.json") | path exists)
    let ruby = (($cwd | path join "Gemfile") | path exists)
    let nix = (($cwd | path join "flake.nix") | path exists)

    let project = if $bun {
        {icon: "", label: "BUN", color: $p.coral}
    } else if $deno {
        {icon: "", label: "DENO", color: $p.cyan}
    } else if $node {
        {icon: "", label: "NODE", color: $p.mint}
    } else if $rust {
        {icon: "", label: "RUST", color: $p.coral}
    } else if $python {
        {icon: "", label: "PYTHON", color: $p.gold}
    } else if $go {
        {icon: "", label: "GO", color: $p.cyan}
    } else if $php {
        {icon: "", label: "PHP", color: $p.violet}
    } else if $ruby {
        {icon: "", label: "RUBY", color: $p.crimson}
    } else if $nix {
        {icon: "", label: "NIX", color: $p.blue}
    } else {
        null
    }

    let manager = if (($cwd | path join "bun.lock") | path exists) or (($cwd | path join "bun.lockb") | path exists) {
        "bun"
    } else if (($cwd | path join "pnpm-lock.yaml") | path exists) {
        "pnpm"
    } else if (($cwd | path join "yarn.lock") | path exists) {
        "yarn"
    } else if (($cwd | path join "package-lock.json") | path exists) {
        "npm"
    } else {
        ""
    }

    if $project == null {
        ""
    } else {
        let label = if $manager == "" {
            $project.label
        } else {
            $"($project.label) · ($manager)"
        }
        (prompt-capsule $"  ($project.icon) ($label)  " $project.color $p.surface_raised)
    }
}

def prompt-environment-segment [] {
    let p = (prompt-palette)
    let virtual_env = ($env.VIRTUAL_ENV? | default "")
    let conda_env = ($env.CONDA_DEFAULT_ENV? | default "")
    let nix_shell = ($env.IN_NIX_SHELL? | default "")
    let devbox = ($env.DEVBOX_SHELL_ENABLED? | default "")
    let ssh = ($env.SSH_CONNECTION? | default "")

    if $virtual_env != "" {
        let name = ($virtual_env | path basename)
        (prompt-capsule $"   ($name)  " $p.mint $p.surface_raised)
    } else if $conda_env != "" {
        (prompt-capsule $"   ($conda_env)  " $p.mint $p.surface_raised)
    } else if $nix_shell != "" {
        (prompt-capsule "   NIX SHELL  " $p.blue $p.surface_raised)
    } else if $devbox != "" {
        (prompt-capsule "  󰆧 DEVBOX  " $p.cyan $p.surface_raised)
    } else if $ssh != "" {
        (prompt-capsule "  󰖟 SSH  " $p.gold $p.surface_raised)
    } else {
        ""
    }
}

def prompt-left [] {
    let location = (prompt-location-segment)
    let jj_segments = (prompt-jj-segments | str join " ")
    let project = (prompt-project-segment)
    let environment = (prompt-environment-segment)

    ([$location, $jj_segments, $project, $environment]
        | where {|segment| $segment != ""}
        | str join " ")
}

def prompt-right [] {
    let p = (prompt-palette)
    let exit_code = ($env.LAST_EXIT_CODE? | default 0)
    let duration_ms = (try {
        $env.CMD_DURATION_MS? | default "0" | into int
    } catch {
        0
    })
    let clock = (date now | format date "%H:%M")

    let failure = if $exit_code != 0 {
        (prompt-capsule $"  󰅖 ($exit_code)  " $p.background $p.failure)
    } else {
        ""
    }

    let duration = if $duration_ms >= 1500 {
        (prompt-capsule $"  󱎫 ($duration_ms) ms  " $p.gold $p.surface_raised)
    } else {
        ""
    }

    let time = (prompt-capsule $"   ($clock)  " $p.foreground_muted $p.surface)

    ([$failure, $duration, $time]
        | where {|segment| $segment != ""}
        | str join " ")
}

let p = (prompt-palette)

$env.PROMPT_COMMAND = {|| prompt-left}
$env.PROMPT_COMMAND_RIGHT = {|| prompt-right}

$env.PROMPT_INDICATOR = $"(ansi --escape {fg: $p.normal_indicator, attr: 'b'})❯ (ansi reset)"
$env.PROMPT_INDICATOR_VI_NORMAL = $"(ansi --escape {fg: $p.normal_indicator, attr: 'b'})❯ (ansi reset)"
$env.PROMPT_INDICATOR_VI_INSERT = $"(ansi --escape {fg: $p.insert_indicator, attr: 'b'})❯ (ansi reset)"
$env.PROMPT_MULTILINE_INDICATOR = $"(ansi --escape {fg: $p.multiline})┊ (ansi reset) "

$env.TRANSIENT_PROMPT_COMMAND = $"(ansi --escape {fg: $p.path_separator})╰─(ansi reset)"
$env.TRANSIENT_PROMPT_COMMAND_RIGHT = ""
$env.TRANSIENT_PROMPT_INDICATOR = ""
$env.TRANSIENT_PROMPT_INDICATOR_VI_NORMAL = ""
$env.TRANSIENT_PROMPT_INDICATOR_VI_INSERT = ""
$env.TRANSIENT_PROMPT_MULTILINE_INDICATOR = ""
