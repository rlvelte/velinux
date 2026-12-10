#!/usr/bin/pwsh

# SSH
$env:SSH_AUTH_SOCK = "$(gpgconf --list-dirs agent-ssh-socket)"

# GnuPG
if (-not [Console]::IsInputRedirected) {
  $env:GPG_TTY = "$(tty)"
}

# Golang
$GoDataHome = if ($env:XDG_DATA_HOME) { $env:XDG_DATA_HOME } else { "$HOME/.local/share" }
$env:GOPATH = "$GoDataHome/go"
$env:GOMODCACHE = "$env:GOPATH/pkg/mod"
$CacheHome = if ($env:XDG_CACHE_HOME) { $env:XDG_CACHE_HOME } else { "$HOME/.cache" }
$env:GOCACHE = "$CacheHome/go-build"
$env:PATH += ":$env:GOPATH/bin"

# Npm
$env:NPM_CONFIG_CACHE = "$CacheHome/npm"

# Opencode
$env:PATH += ":$HOME/.opencode/bin"

# Aspire
$env:PATH += ":$HOME/.aspire/bin"
