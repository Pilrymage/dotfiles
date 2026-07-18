# Small, portable aliases for interactive POSIX shells.

alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'

alias cp='cp -i'
alias mv='mv -i'
alias rm='rm -i'

if command -v eza >/dev/null 2>&1; then
  alias ll='eza -al --group-directories-first'
  alias la='eza -a --group-directories-first'
  alias lt='eza -aT --group-directories-first'
else
  alias ll='ls -lah'
  alias la='ls -A'
fi

if command -v nvim >/dev/null 2>&1; then
  alias vim='nvim'
fi

if command -v git >/dev/null 2>&1; then
  alias gst='git status --short --branch'
fi

if command -v md5sum >/dev/null 2>&1; then
  alias md5='md5sum'
fi
