#Requires -Version 5.1
<#
.SYNOPSIS
    Sets up opencode dotfiles on a new Windows machine.

.DESCRIPTION
    Creates the necessary directories and symlinks for opencode configuration.
    Copies the global config and skills to ~/.config/opencode/.

.EXAMPLE
    .\setup.ps1
#>

$ErrorActionPreference = "Stop"

$opencodeDir = Join-Path $env:USERPROFILE ".config\opencode"
$dotfilesDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$configDir = Join-Path $dotfilesDir "config"

Write-Host "Setting up opencode dotfiles..." -ForegroundColor Cyan

# Create directories
if (-not (Test-Path $opencodeDir)) {
    New-Item -ItemType Directory -Path $opencodeDir -Force | Out-Null
    Write-Host "Created $opencodeDir" -ForegroundColor Green
}

$skillDir = Join-Path $opencodeDir "skill(s)\langchain-docs"
if (-not (Test-Path $skillDir)) {
    New-Item -ItemType Directory -Path $skillDir -Force | Out-Null
    Write-Host "Created $skillDir" -ForegroundColor Green
}

# Copy opencode.json
$sourceConfig = Join-Path $configDir "opencode.json"
$destConfig = Join-Path $opencodeDir "opencode.json"

if (Test-Path $destConfig) {
    $backup = "$destConfig.bak"
    Copy-Item -Path $destConfig -Destination $backup -Force
    Write-Host "Backed up existing config to $backup" -ForegroundColor Yellow
}

Copy-Item -Path $sourceConfig -Destination $destConfig -Force
Write-Host "Copied opencode.json" -ForegroundColor Green

# Copy skill
$sourceSkill = Join-Path $configDir "skill(s)\langchain-docs\SKILL.md"
$destSkill = Join-Path $skillDir "SKILL.md"

Copy-Item -Path $sourceSkill -Destination $destSkill -Force
Write-Host "Copied langchain-docs skill" -ForegroundColor Green

Write-Host ""
Write-Host "Setup complete! Restart opencode to apply changes." -ForegroundColor Cyan
