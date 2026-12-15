#!/usr/bin/pwsh

# Shared
$ConfigHome = if ($env:XDG_CONFIG_HOME) { $env:XDG_CONFIG_HOME } else { "$HOME/.config" }
$DefaultEnv = Join-Path $ConfigHome "environment.d/10-velinux.conf"
if (Test-Path $DefaultEnv) {
    Get-Content $DefaultEnv | ForEach-Object {
        if ($_ -match '^\s*([A-Za-z_][A-Za-z0-9_]*)\s*=\s*(.*?)\s*$') {
            $name = $matches[1]
            $value = $matches[2] -replace '\$\{HOME\}|\$HOME', $HOME
            [Environment]::SetEnvironmentVariable($name, $value, 'Process')
        }
    }
}
Remove-Variable ConfigHome, DefaultEnv -ErrorAction SilentlyContinue

# SSH
$env:SSH_AUTH_SOCK = "$(gpgconf --list-dirs agent-ssh-socket)"

# GnuPG
if (-not [Console]::IsInputRedirected) {
  $env:GPG_TTY = "$(tty)"
}