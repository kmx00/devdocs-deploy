<#
.SYNOPSIS
  Deploy a fresh copy of the devdocs/ template into a target directory.
.DESCRIPTION
  Copies the devdocs/ folder (resolved relative to this script) into
  TARGET_DIR/devdocs. Works from any working directory once aliased.
.PARAMETER Target
  Destination directory (created if needed). Default: current directory.
.PARAMETER Force
  Overwrite an existing devdocs/ folder in the target.
.EXAMPLE
  deploy-devdocs C:\Code\my-project
.EXAMPLE
  deploy-devdocs -Force
#>
[CmdletBinding()]
param(
	[Parameter(Position = 0)]
	[string]$Target = (Get-Location).Path,
	[switch]$Force
)

$ErrorActionPreference = 'Stop'

if ($Target -in @('-h', '--help', '/?', '-?', 'help')) {
	Write-Host 'Usage: devdocs-deploy [TARGET_DIR] [-Force]'
	Write-Host ''
	Write-Host '  TARGET_DIR   Destination directory (created if needed). Default: current dir.'
	Write-Host '  -Force       Overwrite an existing devdocs/ folder in the target.'
	Write-Host ''
	Write-Host 'Copies the devdocs/ template into TARGET_DIR/devdocs.'
	exit 0
}

$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$src = Join-Path $scriptDir 'devdocs'
if (-not (Test-Path -LiteralPath $src -PathType Container)) {
	Write-Error "devdocs source not found at '$src'"
	exit 1
}

$dest = Join-Path $Target 'devdocs'
if (Test-Path -LiteralPath $dest) {
	if (-not $Force) {
		Write-Error "'$dest' already exists (use -Force to overwrite)"
		exit 1
	}
	Remove-Item -LiteralPath $dest -Recurse -Force
}

if (-not (Test-Path -LiteralPath $Target)) {
	New-Item -ItemType Directory -Path $Target -Force | Out-Null
}
Copy-Item -LiteralPath $src -Destination $dest -Recurse
Write-Host "deployed devdocs -> $dest"
