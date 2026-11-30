# ZEN command center — the Nushell command engine is the single source of truth.
# Commands declare documentation/metadata beside their definitions. The native
# `help` and `scope commands` systems index it automatically; no second hand-
# maintained command list or duplicated help text is needed.

@category "shell"
@search-terms command catalog registry metadata introspection inventory
@example "Inspect the full command registry and metadata" "nu-registry"
def nu-registry [] {
    scope commands | sort-by name
}

@category "shell"
@search-terms command palette fuzzy search discover find commands
@example "Search commands for Git-related tools" "nu-palette git"
@example "Show all commands in the files category" "nu-palette --category files"
def nu-palette [
    query?: string
    --category (-c): string
] {
    let matches = if $query == null {
        help commands
    } else {
        help commands --find $query
    }

    if $category == null {
        $matches
    } else {
        $matches | where category == $category
    }
}

@category "shell"
@search-terms command documentation describe usage flags signature examples help
@example "Open detailed help for a command" "nu-help each"
def nu-help [command: string] {
    help $command
}
