#!/usr/bin/pwsh

# History
$MaximumHistoryCount = 5000

$PwshStateDir = if ($env:XDG_STATE_HOME) { "$env:XDG_STATE_HOME/powershell" } else { "$HOME/.local/state/powershell" }
$null = New-Item -ItemType Directory -Path $PwshStateDir -Force
Set-PSReadLineOption -HistorySavePath "$PwshStateDir/history"
Set-PSReadLineOption -HistoryNoDuplicates
Set-PSReadLineOption -PredictionSource History
Set-PSReadLineOption -PredictionViewStyle InlineView
