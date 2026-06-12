[CmdletBinding()]
param(
    [switch]$DryRun
)

$ErrorActionPreference = 'Stop'

$Root = Split-Path -Parent $PSScriptRoot

$Directories = @(
    'inbox/raw',
    'inbox/processed',
    'ideas/raw',
    'ideas/reviewed',
    'ideas/someday',
    'projects',
    'work',
    'life',
    'finance',
    'documents',
    'decisions',
    'reviews',
    'archive',
    'exports',
    '.dailystruggleos/local'
)

function Ensure-Directory {
    param([string]$RelativePath)

    $Path = Join-Path $Root $RelativePath
    if ($DryRun) {
        Write-Host "Would ensure directory: $RelativePath"
        return
    }

    New-Item -ItemType Directory -Force -Path $Path | Out-Null
    Write-Host "Ensured directory: $RelativePath"
}

foreach ($Directory in $Directories) {
    Ensure-Directory -RelativePath $Directory
}

$StateLocal = Join-Path $Root '.dailystruggleos/STATE.local.md'

if (Test-Path $StateLocal) {
    Write-Host 'STATE.local.md already exists; leaving it unchanged.'
}
elseif ($DryRun) {
    Write-Host 'Would create private local state: .dailystruggleos/STATE.local.md'
}
else {
    $Content = @'
# DailyStruggleOS Local State

This file is private and ignored by Git.

## Profile

- name:
- preferred_language:
- timezone:

## Current Focus

- top_priority:
- next_step:

## Open Loops

- [ ] 
- [ ] 
- [ ] 

## Ideas

- raw_capture_folder: ideas/raw
- next_idea_review:

## Last Updated

- date:
- updated_by:
'@

    Set-Content -Path $StateLocal -Value $Content -Encoding UTF8
    Write-Host 'Created private local state: .dailystruggleos/STATE.local.md'
}

Write-Host 'DailyStruggleOS setup complete.'
