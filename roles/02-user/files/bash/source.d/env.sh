#!/bin/bash

# Shared
DEFAULT_ENV="${XDG_CONFIG_HOME:-$HOME/.config}/environment.d/10-velinux.conf"
if [ -r "$DEFAULT_ENV" ]; then
  set -a
  . "$DEFAULT_ENV"
  set +a
fi
unset DEFAULT_ENV

# SSH
SSH_AUTH_SOCK="$(gpgconf --list-dirs agent-ssh-socket)"
export SSH_AUTH_SOCK

# GnuPG
if tty -s 2>/dev/null; then
  GPG_TTY="$(tty)"
  export GPG_TTY
fi
