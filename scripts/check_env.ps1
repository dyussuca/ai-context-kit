<#
.SYNOPSIS
    Deterministic preflight for ai-context-kit (Windows).
    Prints one status line per item so an AI agent can parse it in one call.
.NOTES
    Windows PowerShell 5.1 reads a BOM-less .ps1 as ANSI (CP932 on Japanese Windows),
    which corrupts Japanese literals. Keep this file ASCII-only: Japanese folder
    names are built from code points below.
#>
$ErrorActionPreference = 'Continue'
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8

# Japanese UI name of "My Drive"
$MyDriveJa = -join ([char[]](0x30DE, 0x30A4, 0x30C9, 0x30E9, 0x30A4, 0x30D6))

Write-Output "=== ai-context-kit preflight (Windows) ==="
Write-Output "INFO    | powershell | $($PSVersionTable.PSVersion)"

# --- Python 3.8+ (reject the Microsoft Store alias stub in WindowsApps) ---
$pyOk = $false
foreach ($name in @("python", "py")) {
    $cmd = Get-Command $name -ErrorAction SilentlyContinue
    if (-not $cmd) { continue }
    if ($cmd.Source -like "*\WindowsApps\*") {
        Write-Output "WARN    | $name | $($cmd.Source) is the Microsoft Store alias, not a real Python"
        continue
    }
    $ver = "$(& $cmd.Source --version 2>&1 | Select-Object -First 1)".Trim()
    if ($ver -match "Python 3\.(\d+)" -and [int]$Matches[1] -ge 8) {
        Write-Output "OK      | python | $($cmd.Source) | $ver | use command: $name"
        $pyOk = $true
        break
    }
    Write-Output "WARN    | $name | $($cmd.Source) | unexpected version '$ver'"
}
if (-not $pyOk) { Write-Output "MISSING | python | real Python 3.8+ not found in PATH" }

# --- git (optional: the kit can also be fetched as a ZIP) ---
$git = Get-Command git -ErrorAction SilentlyContinue
if ($git) { Write-Output "OK      | git | $($git.Source)" } else { Write-Output "OPT_NO  | git | not installed (fine; ZIP download works too)" }

# --- agy CLI (optional for the base kit; required by agy-discord-kit) ---
$agy = Get-Command agy -ErrorAction SilentlyContinue
if ($agy) { Write-Output "OK      | agy | $($agy.Source)" } else { Write-Output "OPT_NO  | agy | CLI not in PATH (fine for the base kit; needed later by agy-discord-kit)" }

# --- Google Drive for Desktop: any drive letter (stream mode) or mirror folder ---
$candidates = @()
foreach ($d in (Get-PSDrive -PSProvider FileSystem -ErrorAction SilentlyContinue)) {
    foreach ($sub in @($MyDriveJa, "My Drive")) { $candidates += (Join-Path $d.Root $sub) }
}
foreach ($sub in @($MyDriveJa, "My Drive")) { $candidates += (Join-Path $env:USERPROFILE $sub) }

$found = @($candidates | Where-Object { Test-Path -LiteralPath $_ } | Select-Object -Unique)
if ($found.Count -eq 0) {
    Write-Output "MISSING | gdrive | Google Drive for Desktop folder (e.g. G:\My Drive or its Japanese name) not found"
} else {
    if ($found.Count -gt 1) { Write-Output "WARN    | gdrive | several candidates: $($found -join ' ; ') (ask the user which one)" }
    $root = $found[0]
    Write-Output "OK      | gdrive | $root"
    $ctx = Join-Path $root "ai_context"
    $idx = Join-Path $ctx "index.md"
    if (Test-Path -LiteralPath $idx) {
        if (Select-String -LiteralPath $idx -Pattern "<!-- ADDONS:" -Quiet) {
            Write-Output "EXISTS  | ai_context | $ctx (already initialized by this kit; do not overwrite)"
        } else {
            Write-Output "FOREIGN | ai_context | $ctx exists but was not made by this kit (ask the user before touching it)"
        }
    } else {
        Write-Output "NEW     | ai_context | will be created at $ctx"
    }
    $gem = Join-Path $env:USERPROFILE ".gemini\GEMINI.md"
    if (Test-Path -LiteralPath $gem) { Write-Output "EXISTS  | gemini_md | $gem (merge; keep the user's lines)" } else { Write-Output "NEW     | gemini_md | will be created at $gem" }
}

try {
    $ol = Get-ItemProperty -Path "HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\App Paths\OUTLOOK.EXE" -ErrorAction Stop
    Write-Output "OPT_OK  | outlook_classic | $($ol.'(default)')"
} catch {
    Write-Output "OPT_NO  | outlook_classic | Classic Outlook not detected (optional)"
}
