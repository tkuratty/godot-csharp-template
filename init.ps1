<#
.SYNOPSIS
  Initialize a new project from this template.
.DESCRIPTION
  Replaces __PROJECT_NAME__ placeholders, renames files, generates a .sln,
  and removes this script.
.EXAMPLE
  ./init.ps1 -Name MyGame
#>
[CmdletBinding()]
param(
  [Parameter(Mandatory = $true)]
  [ValidatePattern('^[A-Za-z][A-Za-z0-9_]*$')]
  [string]$Name
)

$ErrorActionPreference = 'Stop'
$root = $PSScriptRoot
$placeholder = '__PROJECT_NAME__'

Write-Host "Initializing project: $Name" -ForegroundColor Cyan

# 1. Replace placeholder in file contents
$targets = Get-ChildItem -Path $root -Recurse -File |
  Where-Object {
    $_.FullName -notmatch '\\\.git\\' -and
    $_.FullName -notmatch '\\\.godot\\' -and
    $_.Name -ne 'init.ps1'
  }

foreach ($f in $targets) {
  $content = Get-Content -Path $f.FullName -Raw -Encoding UTF8
  if ($content -and $content.Contains($placeholder)) {
    $new = $content.Replace($placeholder, $Name)
    Set-Content -Path $f.FullName -Value $new -Encoding UTF8 -NoNewline
    Write-Host "  updated: $($f.FullName.Substring($root.Length + 1))"
  }
}

# 2. Rename files containing the placeholder
Get-ChildItem -Path $root -Recurse -File |
  Where-Object { $_.Name.Contains($placeholder) } |
  ForEach-Object {
    $newName = $_.Name.Replace($placeholder, $Name)
    Rename-Item -Path $_.FullName -NewName $newName
    Write-Host "  renamed: $($_.Name) -> $newName"
  }

# 3. Generate solution
Push-Location $root
try {
  if (-not (Test-Path "$Name.sln")) {
    & dotnet new sln --name $Name | Out-Null
    & dotnet sln "$Name.sln" add "$Name.csproj" | Out-Null
    Write-Host "  generated: $Name.sln"
  }
} finally {
  Pop-Location
}

# 4. Update docs/state.md timestamp
$stateFile = Join-Path $root 'docs\state.md'
if (Test-Path $stateFile) {
  $today = Get-Date -Format 'yyyy-MM-dd'
  (Get-Content $stateFile -Raw) -replace '最終更新: \d{4}-\d{2}-\d{2}', "最終更新: $today" |
    Set-Content -Path $stateFile -Encoding UTF8 -NoNewline
}

# 5. Self-delete
Write-Host "Done. Removing init.ps1." -ForegroundColor Green
Remove-Item -Path $PSCommandPath -Force
