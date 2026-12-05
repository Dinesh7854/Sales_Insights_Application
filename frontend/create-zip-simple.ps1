# Simple PowerShell script to create a zip file of the project
# Uses built-in Compress-Archive command

$projectName = "consumer-pulse-view"
$zipFileName = "$projectName.zip"

Write-Host "Creating zip file: $zipFileName" -ForegroundColor Green

# Remove existing zip file if it exists
if (Test-Path $zipFileName) {
    Remove-Item $zipFileName -Force
    Write-Host "Removed existing zip file" -ForegroundColor Yellow
}

# Create zip file using built-in Compress-Archive
Write-Host "Compressing project files..." -ForegroundColor Cyan

try {
    Compress-Archive -Path @(
        "src",
        "public", 
        "*.json",
        "*.ts",
        "*.js",
        "*.html",
        "*.css",
        "*.md",
        "*.config.*"
    ) -DestinationPath $zipFileName -Force

    # Get file size
    $zipSize = (Get-Item $zipFileName).Length
    $zipSizeMB = [math]::Round($zipSize / 1MB, 2)

    Write-Host "Zip file created successfully!" -ForegroundColor Green
    Write-Host "File: $zipFileName" -ForegroundColor White
    Write-Host "Size: $zipSizeMB MB" -ForegroundColor White
    Write-Host "Location: $(Get-Location)\$zipFileName" -ForegroundColor White
}
catch {
    Write-Host "Error creating zip file:" -ForegroundColor Red
    Write-Host $_.Exception.Message -ForegroundColor Red
}

Write-Host "`nPress any key to continue..."
$null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")

