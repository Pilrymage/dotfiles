function run_if_available --description 'Run a command or report that it is missing'
    if test (count $argv) -eq 0
        printf 'Missing command name\n' >&2
        return 127
    end
    set -l command_name "$argv[1]"
    if not command -q "$command_name"
        printf 'Missing command: %s\n' "$command_name" >&2
        return 127
    end
    command $argv
end
