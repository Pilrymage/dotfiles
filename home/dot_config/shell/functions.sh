# Shared interactive functions for Bash and Zsh.

run_if_available() {
  local command_name="$1"
  shift
  if ! command -v "$command_name" >/dev/null 2>&1; then
    printf 'Missing command: %s\n' "$command_name" >&2
    return 127
  fi
  command "$command_name" "$@"
}

extract() {
  local archive
  if [ "$#" -eq 0 ]; then
    printf 'Usage: extract <archive> [...]\n' >&2
    return 2
  fi

  for archive in "$@"; do
    if [ ! -f "$archive" ]; then
      printf 'Not a file: %s\n' "$archive" >&2
      return 1
    fi

    case "$archive" in
      *.tar|*.tar.gz|*.tgz|*.tar.bz2|*.tbz2|*.tar.xz|*.txz|*.tar.zst)
        run_if_available tar -xf "$archive" || return ;;
      *.zip|*.cbz|*.epub)
        run_if_available unzip "$archive" || return ;;
      *.rar|*.cbr)
        run_if_available unrar x "$archive" || return ;;
      *.7z|*.cb7)
        run_if_available 7z x "$archive" || return ;;
      *.gz)
        run_if_available gunzip "$archive" || return ;;
      *.bz2)
        run_if_available bunzip2 "$archive" || return ;;
      *.xz)
        run_if_available unxz "$archive" || return ;;
      *.zst)
        run_if_available unzstd "$archive" || return ;;
      *.deb)
        run_if_available ar x "$archive" || return ;;
      *)
        printf 'Unsupported archive: %s\n' "$archive" >&2
        return 2 ;;
    esac
  done
}

mkcd() {
  [ "$#" -eq 1 ] || {
    printf 'Usage: mkcd <directory>\n' >&2
    return 2
  }
  mkdir -p "$1" && cd "$1"
}

proxy_on() {
  local proxy_url="${1:-${LOCAL_PROXY_URL:-}}"
  if [ -z "$proxy_url" ]; then
    printf 'Usage: proxy_on <url> (or set LOCAL_PROXY_URL)\n' >&2
    return 2
  fi
  http_proxy=$proxy_url
  https_proxy=$proxy_url
  all_proxy=$proxy_url
  HTTP_PROXY=$proxy_url
  HTTPS_PROXY=$proxy_url
  ALL_PROXY=$proxy_url
  export http_proxy https_proxy all_proxy HTTP_PROXY HTTPS_PROXY ALL_PROXY
}

proxy_off() {
  unset http_proxy https_proxy all_proxy HTTP_PROXY HTTPS_PROXY ALL_PROXY
}
