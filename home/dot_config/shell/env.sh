# Shared environment for Bash and Zsh.

: "${XDG_CONFIG_HOME:=$HOME/.config}"
: "${XDG_DATA_HOME:=$HOME/.local/share}"
: "${XDG_CACHE_HOME:=$HOME/.cache}"
: "${XDG_STATE_HOME:=$HOME/.local/state}"
export XDG_CONFIG_HOME XDG_DATA_HOME XDG_CACHE_HOME XDG_STATE_HOME

path_prepend() {
  [ -d "$1" ] || return 0
  case ":${PATH:-}:" in
    *":$1:"*) ;;
    *) PATH="$1${PATH:+:$PATH}" ;;
  esac
  export PATH
}

for shell_path in "$HOME/.emacs.d/bin" "$HOME/.bin" "$HOME/.local/bin"; do
  path_prepend "$shell_path"
done
unset shell_path

# Guix profiles are optional and only loaded when installed.
for guix_profile in "$HOME/.config/guix/current/etc/profile" "$HOME/.guix-profile/etc/profile"; do
  [ -r "$guix_profile" ] && . "$guix_profile"
done
unset guix_profile

if [ -z "${EDITOR:-}" ]; then
  for editor_command in nvim vim vi; do
    if command -v "$editor_command" >/dev/null 2>&1; then
      EDITOR="$editor_command"
      break
    fi
  done
  unset editor_command
fi
[ -n "${EDITOR:-}" ] && export EDITOR
: "${VISUAL:=${EDITOR:-vi}}"
export VISUAL

if [ -z "${PAGER:-}" ] && command -v less >/dev/null 2>&1; then
  PAGER=less
fi
[ -n "${PAGER:-}" ] && export PAGER
: "${MANPAGER:=${PAGER:-less}}"
export MANPAGER
