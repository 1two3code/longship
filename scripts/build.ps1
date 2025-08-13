# Longship Ink Project Build Script
# This script compiles Ink stories and manages the project

param(
  [string]$Action = "build",
  [string]$StoryFile = "stories/main.ink",
  [string]$OutputFile = "output/main.json"
)

Write-Host "Longship Ink Project Build Script" -ForegroundColor Green
Write-Host "=================================" -ForegroundColor Green

# Check if Ink compiler is available
function Test-InkCompiler {
  try {
    # Try inklecate first (the official inkle/ink compiler)
    $inklecate = Get-Command inklecate -ErrorAction Stop
    Write-Host "Ink compiler (inklecate) found at: $($inklecate.Source)" -ForegroundColor Green
    $script:inkCompiler = "inklecate"
    return $true
  }
  catch {
    try {
      # Try 'inkle' as alternative name
      $inkle = Get-Command inkle -ErrorAction Stop
      Write-Host "Ink compiler (inkle) found at: $($inkle.Source)" -ForegroundColor Green
      $script:inkCompiler = "inkle"
      return $true
    }
    catch {
      Write-Host "Ink compiler not found. Please install it first:" -ForegroundColor Red
      Write-Host "Download from: https://github.com/inkle/ink/releases" -ForegroundColor Yellow
      Write-Host "Or build from source: https://github.com/inkle/ink" -ForegroundColor Yellow
      Write-Host "Note: The npm package 'ink' is NOT the inkle/ink compiler!" -ForegroundColor Red
      return $false
    }
  }
}

# Build the main story
function Build-Story {
  param(
    [string]$InputFile,
    [string]$OutputFile
  )
    
  Write-Host "Building story from: $InputFile" -ForegroundColor Cyan
  Write-Host "Output to: $OutputFile" -ForegroundColor Cyan
    
  # Create output directory if it doesn't exist
  $outputDir = Split-Path $OutputFile -Parent
  if (!(Test-Path $outputDir)) {
    New-Item -ItemType Directory -Path $outputDir -Force | Out-Null
  }
    
  # Compile the story
  try {
    & $script:inkCompiler -j -o $OutputFile $InputFile
    if ($LASTEXITCODE -eq 0) {
      Write-Host "Story compiled successfully!" -ForegroundColor Green
    }
    else {
      Write-Host "Story compilation failed!" -ForegroundColor Red
    }
  }
  catch {
    Write-Host "Error compiling story: $_" -ForegroundColor Red
  }
}

# Validate story structure
function Test-StoryStructure {
  Write-Host "Validating story structure..." -ForegroundColor Cyan
    
  $requiredFiles = @(
    "stories/main.ink",
    "definitions/characters.ink",
    "definitions/items.ink",
    "definitions/stats.ink",
    "definitions/effects.ink"
  )
    
  $missingFiles = @()
  foreach ($file in $requiredFiles) {
    if (!(Test-Path $file)) {
      $missingFiles += $file
    }
  }
    
  if ($missingFiles.Count -gt 0) {
    Write-Host "Missing required files:" -ForegroundColor Red
    foreach ($file in $missingFiles) {
      Write-Host "  - $file" -ForegroundColor Red
    }
    return $false
  }
  else {
    Write-Host "All required files present!" -ForegroundColor Green
    return $true
  }
}

# Clean output directory
function Clear-Output {
  Write-Host "Cleaning output directory..." -ForegroundColor Cyan
  if (Test-Path "output") {
    Remove-Item "output\*" -Recurse -Force
    Write-Host "Output directory cleaned!" -ForegroundColor Green
  }
}

# Show project status
function Show-ProjectStatus {
  Write-Host "Project Status:" -ForegroundColor Cyan
  Write-Host "==============" -ForegroundColor Cyan
    
  $storyFiles = Get-ChildItem "stories" -Recurse -Filter "*.ink" | Measure-Object
  $definitionFiles = Get-ChildItem "definitions" -Recurse -Filter "*.ink" | Measure-Object
    
  Write-Host "Story files: $($storyFiles.Count)" -ForegroundColor White
  Write-Host "Definition files: $($definitionFiles.Count)" -ForegroundColor White
    
  if (Test-Path "output/main.json") {
    $outputSize = (Get-Item "output/main.json").Length
    Write-Host "Compiled story size: $($outputSize) bytes" -ForegroundColor White
  }
  else {
    Write-Host "No compiled story found" -ForegroundColor Yellow
  }
}

# Main execution
switch ($Action.ToLower()) {
  "build" {
    if (Test-InkCompiler) {
      if (Test-StoryStructure) {
        Build-Story -InputFile $StoryFile -OutputFile $OutputFile
      }
    }
  }
  "clean" {
    Clear-Output
  }
  "status" {
    Show-ProjectStatus
  }
  "validate" {
    Test-StoryStructure
  }
  "help" {
    Write-Host "Usage: .\build.ps1 [Action] [StoryFile] [OutputFile]" -ForegroundColor Yellow
    Write-Host "" -ForegroundColor White
    Write-Host "Actions:" -ForegroundColor White
    Write-Host "  build     - Compile the story (default)" -ForegroundColor White
    Write-Host "  clean     - Clean output directory" -ForegroundColor White
    Write-Host "  status    - Show project status" -ForegroundColor White
    Write-Host "  validate  - Validate story structure" -ForegroundColor White
    Write-Host "  help      - Show this help message" -ForegroundColor White
    Write-Host "" -ForegroundColor White
    Write-Host "Examples:" -ForegroundColor White
    Write-Host "  .\build.ps1" -ForegroundColor White
    Write-Host "  .\build.ps1 build stories/main.ink output/story.json" -ForegroundColor White
    Write-Host "  .\build.ps1 clean" -ForegroundColor White
    Write-Host "  .\build.ps1 status" -ForegroundColor White
    Write-Host "" -ForegroundColor White
    Write-Host "Note: Requires inklecate compiler from https://github.com/inkle/ink" -ForegroundColor Yellow
  }
  default {
    Write-Host "Unknown action: $Action" -ForegroundColor Red
    Write-Host "Use 'help' action to see available options" -ForegroundColor Yellow
  }
}
