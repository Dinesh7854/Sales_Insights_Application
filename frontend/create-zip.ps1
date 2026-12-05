# PowerShell script to create a zip file of the project
# Excludes node_modules and other unnecessary files

$projectName = "consumer-pulse-view"
$zipFileName = "$projectName.zip"
$sourceDir = "."
$excludePatterns = @(
    "node_modules",
    ".git",
    ".gitignore",
    "*.log",
    "*.tmp",
    "*.zip",
    "create-zip.ps1",
    "create-zip.bat",
    "temp-zip"
)

Write-Host "Creating zip file: $zipFileName" -ForegroundColor Green

# Remove existing zip file if it exists
if (Test-Path $zipFileName) {
    Remove-Item $zipFileName -Force
    Write-Host "Removed existing zip file" -ForegroundColor Yellow
}

# Create temporary directory for zipping
$tempDir = "temp-zip"
if (Test-Path $tempDir) {
    Remove-Item $tempDir -Recurse -Force
}
New-Item -ItemType Directory -Path $tempDir | Out-Null

# Copy project files to temp directory, excluding unwanted files
Write-Host "Copying project files..." -ForegroundColor Cyan

Get-ChildItem -Path $sourceDir -Recurse | ForEach-Object {
    $relativePath = $_.Name
    if ($_.FullName -ne $_.Directory.FullName) {
        $relativePath = $_.FullName.Substring($_.Directory.FullName.Length + 1)
    }
    
    $shouldExclude = $false
    
    foreach ($pattern in $excludePatterns) {
        if ($relativePath -like "*$pattern*") {
            $shouldExclude = $true
            break
        }
    }
    
    if (-not $shouldExclude) {
        $targetPath = Join-Path $tempDir $relativePath
        if ($_.PSIsContainer) {
            New-Item -ItemType Directory -Path $targetPath -Force | Out-Null
        } else {
            $targetDir = Split-Path $targetPath -Parent
            if (-not (Test-Path $targetDir)) {
                New-Item -ItemType Directory -Path $targetDir -Force | Out-Null
            }
            Copy-Item $_.FullName -Destination $targetPath
        }
    }
}

# Create zip file using .NET compression
Write-Host "Compressing files..." -ForegroundColor Cyan

Add-Type -AssemblyName System.IO.Compression.FileSystem
[System.IO.Compression.ZipFile]::CreateFromDirectory($tempDir, $zipFileName, [System.IO.Compression.CompressionLevel]::Optimal, $false)

# Clean up temp directory
Remove-Item $tempDir -Recurse -Force

# Get file size
$zipSize = (Get-Item $zipFileName).Length
$zipSizeMB = [math]::Round($zipSize / 1MB, 2)

Write-Host "Zip file created successfully!" -ForegroundColor Green
Write-Host "File: $zipFileName" -ForegroundColor White
Write-Host "Size: $zipSizeMB MB" -ForegroundColor White
Write-Host "Location: $(Get-Location)\$zipFileName" -ForegroundColor White

Write-Host "`nPress any key to continue..."
$null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
