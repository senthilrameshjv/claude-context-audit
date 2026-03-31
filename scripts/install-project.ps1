$ErrorActionPreference = 'Stop'

$repoOwner = 'senthilrameshjv'
$repoName = 'claude-context-audit'
$ref = if ($args.Count -gt 0 -and $args[0]) { $args[0] } else { 'main' }
$archiveUrl = "https://github.com/$repoOwner/$repoName/archive/refs/heads/$ref.zip"
$tempRoot = Join-Path $env:TEMP "$repoName-$ref"
$zipPath = Join-Path $tempRoot 'archive.zip'
$extractRoot = Join-Path $tempRoot 'extract'
$sourceRoot = Join-Path $extractRoot "$repoName-$ref"

if (Test-Path $tempRoot) {
    Remove-Item $tempRoot -Recurse -Force
}

New-Item -ItemType Directory -Path $extractRoot -Force | Out-Null

try {
    Invoke-WebRequest -Uri $archiveUrl -OutFile $zipPath
    Expand-Archive -Path $zipPath -DestinationPath $extractRoot -Force

    if (-not (Test-Path $sourceRoot)) {
        throw "Could not find extracted archive at $sourceRoot"
    }

    Copy-Item (Join-Path $sourceRoot '.claude') . -Recurse -Force
    Copy-Item (Join-Path $sourceRoot '.agents') . -Recurse -Force
    Copy-Item (Join-Path $sourceRoot '.opencode') . -Recurse -Force
    Copy-Item (Join-Path $sourceRoot 'CLAUDE.md') . -Force
    Copy-Item (Join-Path $sourceRoot 'AGENTS.md') . -Force

    Write-Output "Installed Claude, OpenCode, and Codex context artifacts into $(Get-Location)"
    Write-Output 'Next: update CLAUDE.md and AGENTS.md for this project, then reload your assistant.'
}
finally {
    if (Test-Path $tempRoot) {
        Remove-Item $tempRoot -Recurse -Force
    }
}
