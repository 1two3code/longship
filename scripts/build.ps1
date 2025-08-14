# Longship Ink Project Build Script
# This script compiles Ink stories and manages the project

param(
  [Parameter(Position = 0)]
  [string]$Action = "build",
  [Parameter(Position = 1)]
  [string]$StoryFile = "stories/main.ink",
  [Parameter(Position = 2)]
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

# Build a story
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

# Validate project structure
function Test-ProjectStructure {
  Write-Host "Validating project structure..." -ForegroundColor Cyan
    
  # Check for required directories
  $requiredDirs = @(
    "stories",
    "definitions", 
    "output",
    "web_player"
  )
    
  $missingDirs = @()
  foreach ($dir in $requiredDirs) {
    if (!(Test-Path $dir)) {
      $missingDirs += $dir
    }
  }
    
  if ($missingDirs.Count -gt 0) {
    Write-Host "Missing required directories:" -ForegroundColor Red
    foreach ($dir in $missingDirs) {
      Write-Host "  - $dir" -ForegroundColor Red
    }
    return $false
  }
    
  # Check for definition files
  $definitionFiles = @(
    "definitions/characters_simple.ink",
    "definitions/items_minimal.ink", 
    "definitions/stats_minimal.ink",
    "definitions/effects_minimal.ink",
    "stories/main.ink"
  )
    
  $missingFiles = @()
  foreach ($file in $definitionFiles) {
    if (!(Test-Path $file)) {
      $missingFiles += $file
    }
  }
    
  if ($missingFiles.Count -gt 0) {
    Write-Host "Missing definition files:" -ForegroundColor Red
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

# Build all stories
function Build-AllStories {
  Write-Host "Building all stories..." -ForegroundColor Cyan
    
  # Build main story
  if (Test-Path "stories/main.ink") {
    Build-Story -InputFile "stories/main.ink" -OutputFile "output/main.json"
  }
  else {
    Write-Host "Main story not found: stories/main.ink" -ForegroundColor Yellow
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
    
  # Count files by type
  $storyFiles = Get-ChildItem "stories" -Recurse -Filter "*.ink" | Measure-Object
  $definitionFiles = Get-ChildItem "definitions" -Recurse -Filter "*.ink" | Measure-Object
  $outputFiles = Get-ChildItem "output" -Filter "*.json" | Measure-Object
    
  Write-Host "Story files: $($storyFiles.Count)" -ForegroundColor White
  Write-Host "Definition files: $($definitionFiles.Count)" -ForegroundColor White
  Write-Host "Compiled stories: $($outputFiles.Count)" -ForegroundColor White
    
  # Show definition files
  Write-Host "`nDefinition Files:" -ForegroundColor Cyan
  $defFiles = Get-ChildItem "definitions" -Filter "*.ink"
  foreach ($file in $defFiles) {
    Write-Host "  - $($file.Name)" -ForegroundColor White
  }
    
  # Show story files
  Write-Host "`nStory Files:" -ForegroundColor Cyan
  $storyFiles = Get-ChildItem "stories" -Filter "*.ink"
  foreach ($file in $storyFiles) {
    Write-Host "  - $($file.Name)" -ForegroundColor White
  }
    
  # Show compiled stories
  if ($outputFiles.Count -gt 0) {
    Write-Host "`nCompiled Stories:" -ForegroundColor Cyan
    $outFiles = Get-ChildItem "output" -Filter "*.json"
    foreach ($file in $outFiles) {
      $size = (Get-Item $file.FullName).Length
      Write-Host "  - $($file.Name) ($size bytes)" -ForegroundColor White
    }
  }
}

# Validate a specific story
function Test-Story {
  param(
    [string]$StoryFile
  )
    
  if (!(Test-Path $StoryFile)) {
    Write-Host "Story file not found: $StoryFile" -ForegroundColor Red
    return $false
  }
    
  Write-Host "Validating story: $StoryFile" -ForegroundColor Cyan
    
  try {
    & $script:inkCompiler $StoryFile
    if ($LASTEXITCODE -eq 0) {
      Write-Host "Story validation successful!" -ForegroundColor Green
      return $true
    }
    else {
      Write-Host "Story validation failed!" -ForegroundColor Red
      return $false
    }
  }
  catch {
    Write-Host "Error validating story: $_" -ForegroundColor Red
    return $false
  }
}

# Main execution
$Action = $Action.Split(' ')[0]  # Take only the first word
switch ($Action.ToLower()) {
  "build" {
    if (Test-InkCompiler) {
      if (Test-ProjectStructure) {
        Build-Story -InputFile $StoryFile -OutputFile $OutputFile
      }
    }
  }
  "build-all" {
    if (Test-InkCompiler) {
      if (Test-ProjectStructure) {
        Build-AllStories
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
    Test-ProjectStructure
  }
  "test-story" {
    if (Test-InkCompiler) {
      Test-Story -StoryFile $StoryFile
    }
  }
  "help" {
    Write-Host "Usage: .\build.ps1 [Action] [StoryFile] [OutputFile]" -ForegroundColor Yellow
    Write-Host "" -ForegroundColor White
    Write-Host "Actions:" -ForegroundColor White
    Write-Host "  build       - Compile a specific story (default)" -ForegroundColor White
    Write-Host "  build-all   - Compile all stories in the project" -ForegroundColor White
    Write-Host "  clean       - Clean output directory" -ForegroundColor White
    Write-Host "  status      - Show project status" -ForegroundColor White
    Write-Host "  validate    - Validate project structure" -ForegroundColor White
    Write-Host "  test-story  - Validate a specific story file" -ForegroundColor White
    Write-Host "  help        - Show this help message" -ForegroundColor White
    Write-Host "" -ForegroundColor White
    Write-Host "Examples:" -ForegroundColor White
    Write-Host "  .\build.ps1" -ForegroundColor White
    Write-Host "  .\build.ps1 build stories/main.ink output/story.json" -ForegroundColor White
    Write-Host "  .\build.ps1 build-all" -ForegroundColor White
    Write-Host "  .\build.ps1 test-story stories/main.ink" -ForegroundColor White
    Write-Host "  .\build.ps1 clean" -ForegroundColor White
    Write-Host "  .\build.ps1 status" -ForegroundColor White
    Write-Host "" -ForegroundColor White
    Write-Host "Project Structure:" -ForegroundColor White
    Write-Host "  stories/           - Main story files" -ForegroundColor White
    Write-Host "  examples/          - Example stories" -ForegroundColor White
    Write-Host "  definitions/       - Game system definitions" -ForegroundColor White
    Write-Host "  output/            - Compiled JSON files" -ForegroundColor White
    Write-Host "  web_player/        - Web player for stories" -ForegroundColor White
    Write-Host "" -ForegroundColor White
    Write-Host "Note: Requires inklecate compiler from https://github.com/inkle/ink" -ForegroundColor Yellow
  }
  default {
    Write-Host "Unknown action: $Action" -ForegroundColor Red
    Write-Host "Use 'help' action to see available options" -ForegroundColor Yellow
  }
}
