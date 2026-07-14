<#
.SYNOPSIS
  Install the devdocs-deploy command on Windows (PowerShell + cmd).
.DESCRIPTION
  Adds this repo's folder to the current user's PATH so `devdocs-deploy`
  is callable from any shell. Idempotent. Dot-source this script
  (`. .\install.ps1`) to also make it work in the current session with no
  restart; new shells pick it up automatically.
#>
[CmdletBinding()]
param()

$ErrorActionPreference = 'Stop'
$repo = $PSScriptRoot
if (-not $repo) { $repo = Split-Path -Parent $MyInvocation.MyCommand.Path }

$userPath = [Environment]::GetEnvironmentVariable('Path', 'User')
$entries  = @()
if ($userPath) { $entries = $userPath.Split(';') | Where-Object { $_ -ne '' } }

$already = $entries | Where-Object { $_.TrimEnd('\') -ieq $repo.TrimEnd('\') }
if ($already) {
	Write-Host "already on user PATH: $repo"
} else {
	$newPath = (@($entries) + $repo) -join ';'
	[Environment]::SetEnvironmentVariable('Path', $newPath, 'User')
	Write-Host "added to user PATH: $repo"
}

# Make it usable in the CURRENT session (effective only when dot-sourced).
if (($env:Path -split ';') -notcontains $repo) {
	$env:Path = "$env:Path;$repo"
}

Write-Host ""
Write-Host "Installed. Try:  devdocs-deploy --help"
Write-Host "New shells work automatically. This session works now only if you"
Write-Host "dot-sourced the installer:  . .\install.ps1"
