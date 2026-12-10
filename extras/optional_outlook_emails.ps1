<#
.SYNOPSIS
    [OPTIONAL EXTENSION] Fetch recent emails from Classic Outlook on Windows via COM (MAPI).
.DESCRIPTION
    Useful if your university or work email is configured in Classic Outlook (desktop app).
    Your AI agent can run this read-only script to summarize unread notices or deadlines
    without needing external IMAP/OAuth setup.
    Note: Requires Classic Outlook (not the WebView-based "New Outlook").
.EXAMPLE
    powershell -ExecutionPolicy Bypass -File scripts\optional_outlook_emails.ps1 -Count 10
#>
param (
    [int]$Count = 5
)

$ErrorActionPreference = 'Stop'
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8

try {
    $outlook = New-Object -ComObject Outlook.Application
    $mapi = $outlook.GetNameSpace("MAPI")

    # Trigger Send/Receive to sync with mail server
    $syncObjects = $mapi.SyncObjects
    for ($i = 1; $i -le $syncObjects.Count; $i++) {
        $syncObjects.Item($i).Start()
    }
    Start-Sleep -Seconds 3

    $inbox = $mapi.GetDefaultFolder(6) # 6 = olFolderInbox
    $items = $inbox.Items
    $items.Sort("[ReceivedTime]", $true)

    $result = @()
    $idx = 0
    foreach ($item in $items) {
        if ($idx -ge $Count) { break }

        $bodyPreview = ""
        if ($item.Body) {
            $cleanBody = $item.Body -replace "\s+", " "
            $bodyPreview = if ($cleanBody.Length -gt 300) { $cleanBody.Substring(0, 300) + "..." } else { $cleanBody }
        }

        $result += [PSCustomObject]@{
            No           = $idx + 1
            ReceivedTime = $item.ReceivedTime.ToString("yyyy-MM-dd HH:mm:ss")
            Sender       = "$($item.SenderName) <$($item.SenderEmailAddress)>"
            Subject      = $item.Subject
            BodyPreview  = $bodyPreview
        }
        $idx++
    }

    $result | Format-List
} catch {
    Write-Error "Outlook COM Fetch Error: $_"
}
