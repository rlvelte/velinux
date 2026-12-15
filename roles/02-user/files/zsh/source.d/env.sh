#!/bin/zsh

# Shared
DEFAULT_ENV="${XDG_CONFIG_HOME:-$HOME/.config}/environment.d/10-velinux.conf"
if [ -r "$DEFAULT_ENV" ]; then
  set -a
  . "$DEFAULT_ENV"
  set +a
fi
unset DEFAULT_ENV

# SSH
export SSH_AUTH_SOCK=$(gpgconf --list-dirs agent-ssh-socket)

# GnuPG
if tty -s 2>/dev/null; then
  export GPG_TTY=$(tty)
fi
