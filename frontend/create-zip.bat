@echo off
echo Creating zip file for consumer-pulse-view project...
echo.

REM Check if PowerShell is available
powershell -Command "Get-Command Compress-Archive" >nul 2>&1
if %errorlevel% neq 0 (
    echo PowerShell is not available or Compress-Archive cmdlet not found.
    echo Please install PowerShell 5.0+ or use 7-Zip manually.
    pause
    exit /b 1
)

REM Create zip using PowerShell
powershell -Command "& { $ErrorActionPreference = 'Stop'; try { if (Test-Path 'consumer-pulse-view.zip') { Remove-Item 'consumer-pulse-view.zip' -Force } Compress-Archive -Path 'src', 'public', '*.json', '*.ts', '*.js', '*.html', '*.css', '*.md' -DestinationPath 'consumer-pulse-view.zip' -Force; $size = (Get-Item 'consumer-pulse-view.zip').Length; $sizeMB = [math]::Round($size / 1MB, 2); Write-Host 'Zip file created successfully!' -ForegroundColor Green; Write-Host \"File: consumer-pulse-view.zip\" -ForegroundColor White; Write-Host \"Size: $sizeMB MB\" -ForegroundColor White; Write-Host \"Location: $(Get-Location)\\consumer-pulse-view.zip\" -ForegroundColor White } catch { Write-Host 'Error creating zip file:' -ForegroundColor Red; Write-Host $_.Exception.Message -ForegroundColor Red } }"

echo.
echo Zip file creation completed!
pause

