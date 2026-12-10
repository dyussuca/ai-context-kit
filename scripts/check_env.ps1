<#
.SYNOPSIS
    Deterministic preflight for ai-context-kit (Windows).
    Prints one status line per item so an AI agent can parse it in one call.
#>
$ErrorActionPreference = 'Continue'
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8

function Check-Cmd {
    param([string]$Name, [string[]]$VersionArgs = @("--version"))
    $cmd = Get-Command $Name -ErrorAction SilentlyContinue
    if (-not $cmd) { Write-Output "MISSING | $Name | not found in PATH"; return }
    $ver = ""
    try { $ver = "$(& $cmd.Source @VersionArgs 2>&1 | Select-Object -First 1)".Trim() } catch { $ver = "(version check failed)" }
    Write-Output "OK      | $Name | $($cmd.Source) | $ver"
}

Write-Output "=== ai-context-kit preflight (Windows) ==="
Check-Cmd "agy" @("--version")
Check-Cmd "python" @("--version")

$driveFound = $null
foreach ($letter in @("G", "H", "I", "D", "E", "F")) {
    foreach ($sub in @("マイドライブ", "My Drive")) {
        $cand = "${letter}:\${sub}"
        if (Test-Path -LiteralPath $cand) { $driveFound = $cand; break }
    }
    if ($driveFound) { break }
}
if ($driveFound) {
    Write-Output "OK      | gdrive | $driveFound"
    if (Test-Path -LiteralPath (Join-Path $driveFound "ai_context\index.md")) {
        Write-Output "EXISTS  | ai_context | $(Join-Path $driveFound 'ai_context') (already initialized; do not overwrite)"
    } else {
        Write-Output "NEW     | ai_context | will be created at $(Join-Path $driveFound 'ai_context')"
    }
} else {
    Write-Output "MISSING | gdrive | Google Drive for Desktop mount (e.g. G:\マイドライブ or G:\My Drive) not found"
}

try {
    $ol = Get-ItemProperty -Path "HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\App Paths\OUTLOOK.EXE" -ErrorAction Stop
    Write-Output "OPT_OK  | outlook_classic | $($ol.'(default)')"
} catch {
    Write-Output "OPT_NO  | outlook_classic | Classic Outlook not detected (optional)"
}
