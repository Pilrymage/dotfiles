# Portable Fish configuration.

set -q XDG_CONFIG_HOME; or set -gx XDG_CONFIG_HOME "$HOME/.config"
set -q XDG_DATA_HOME; or set -gx XDG_DATA_HOME "$HOME/.local/share"
set -q XDG_CACHE_HOME; or set -gx XDG_CACHE_HOME "$HOME/.cache"
set -q XDG_STATE_HOME; or set -gx XDG_STATE_HOME "$HOME/.local/state"

for shell_path in "$HOME/.emacs.d/bin" "$HOME/.bin" "$HOME/.local/bin"
    if test -d "$shell_path"
        fish_add_path --global --prepend "$shell_path"
    end
end

if not set -q EDITOR
    for editor_command in nvim vim vi
        if command -q "$editor_command"
            set -gx EDITOR "$editor_command"
            break
        end
    end
end
if not set -q VISUAL; and set -q EDITOR
    set -gx VISUAL "$EDITOR"
end
if not set -q PAGER; and command -q less
    set -gx PAGER less
end
if not set -q MANPAGER; and set -q PAGER
    set -gx MANPAGER "$PAGER"
end

if test -r "$XDG_CONFIG_HOME/fish/local.fish"
    source "$XDG_CONFIG_HOME/fish/local.fish"
end

status is-interactive; or return

set -g fish_greeting
fish_default_key_bindings

alias .. 'cd ..'
alias ... 'cd ../..'
alias .... 'cd ../../..'
alias cp 'cp -i'
alias mv 'mv -i'
alias rm 'rm -i'

if command -q eza
    alias ll 'eza -al --group-directories-first'
    alias la 'eza -a --group-directories-first'
    alias lt 'eza -aT --group-directories-first'
else
    alias ll 'ls -lah'
    alias la 'ls -A'
end

if command -q nvim
    alias vim nvim
end
if command -q git
    alias gst 'git status --short --branch'
end
if command -q md5sum
    alias md5 md5sum
end
