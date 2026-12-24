$ErrorActionPreference = 'Stop'
$HomeDir = $env:USERPROFILE

$paths = @(
  (Join-Path $HomeDir ".gemini\config\skills\document-it"),
  (Join-Path $HomeDir ".codex\skills\document-it"),
  (Join-Path $HomeDir ".claude\skills\document-it"),
  (Join-Path $HomeDir ".empryo\skills\document-it"),
  (Join-Path $HomeDir ".agents\skills\document-it")
)

foreach ($p in $paths) {
  if (Test-Path -LiteralPath $p) {
    $item = Get-Item -LiteralPath $p -Force
    if ($item.LinkType) { [System.IO.Directory]::Delete($p, $false) }
    else { Remove-Item -LiteralPath $p -Recurse -Force }
    Write-Host "Removed: $p" -ForegroundColor Yellow
  }
}

Write-Host "Document-It skill uninstalled." -ForegroundColor Cyan
