#!/bin/zsh

# SSH
export SSH_AUTH_SOCK=$(gpgconf --list-dirs agent-ssh-socket)

# GnuPG
if tty -s 2>/dev/null; then
  export GPG_TTY=$(tty)
fi

# Golang
export GOPATH="${XDG_DATA_HOME:-$HOME/.local/share}/go"
export GOMODCACHE="$GOPATH/pkg/mod"
export GOCACHE="${XDG_CACHE_HOME:-$HOME/.cache}/go-build"
export PATH="$PATH:$GOPATH/bin"

# Npm
export NPM_CONFIG_CACHE="${XDG_CACHE_HOME:-$HOME/.cache}/npm"

# Opencode
export PATH="$PATH:$HOME/.opencode/bin"

# Aspire
export PATH="$PATH:$HOME/.aspire/bin"
