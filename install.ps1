<#
.SYNOPSIS
  Installs the Document-It global skill into ~/.agents/skills/document-it and links it to Antigravity and Codex.
#>
$ErrorActionPreference = 'Stop'

$RepoRoot  = Split-Path -Parent $MyInvocation.MyCommand.Path
$HomeDir   = $env:USERPROFILE
$Canonical = Join-Path $HomeDir ".agents\skills\document-it"

Write-Host "Installing Document-It skill -> $Canonical" -ForegroundColor Cyan
if (Test-Path -LiteralPath $Canonical) {
  Remove-Item -LiteralPath $Canonical -Recurse -Force
}
New-Item -ItemType Directory -Path $Canonical -Force | Out-Null

Copy-Item -LiteralPath (Join-Path $RepoRoot "SKILL.md") -Destination (Join-Path $Canonical "SKILL.md") -Force
Copy-Item -LiteralPath (Join-Path $RepoRoot "assets") -Destination (Join-Path $Canonical "assets") -Recurse -Force
Copy-Item -LiteralPath (Join-Path $RepoRoot "references") -Destination (Join-Path $Canonical "references") -Recurse -Force
Write-Host "  ✓ Installed canonical skill -> $Canonical" -ForegroundColor Green

function Link-SkillDir {
  param([string]$ParentDir, [string]$Label)
  if (Test-Path -LiteralPath $ParentDir) {
    $skillsDir = Join-Path $ParentDir "skills"
    New-Item -ItemType Directory -Path $skillsDir -Force | Out-Null
    $linkPath = Join-Path $skillsDir "document-it"
    if (Test-Path -LiteralPath $linkPath) {
      $item = Get-Item -LiteralPath $linkPath -Force
      if ($item.LinkType) { [System.IO.Directory]::Delete($linkPath, $false) }
      else { Remove-Item -LiteralPath $linkPath -Recurse -Force }
    }
    New-Item -ItemType Junction -Path $linkPath -Target $Canonical | Out-Null
    Write-Host "  ✓ Linked $Label -> $linkPath" -ForegroundColor Green
  }
}

Link-SkillDir -ParentDir (Join-Path $HomeDir ".gemini\config") -Label "Antigravity"
Link-SkillDir -ParentDir (Join-Path $HomeDir ".codex") -Label "Codex"
Link-SkillDir -ParentDir (Join-Path $HomeDir ".claude") -Label "Claude Code"
Link-SkillDir -ParentDir (Join-Path $HomeDir ".empryo") -Label "Empryo"

Write-Host ""
Write-Host "Done! Trigger anytime with /document-it or 'use document-it to set up the 8 project docs'." -ForegroundColor Cyan
