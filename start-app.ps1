# PowerShell script to start Expo app with Windows fix
# This fixes the "node:sea" directory error on Windows

Write-Host "Starting Produce Traceability App..." -ForegroundColor Green
Write-Host ""

# Navigate to project directory
Set-Location "C:\games\New folder (2)"

# Set environment variable to fix Windows path issue
$env:EXPO_NO_METRO_LAZY = "1"

# Clear .expo cache
Write-Host "Clearing cache..." -ForegroundColor Yellow
Remove-Item -Recurse -Force .expo -ErrorAction SilentlyContinue

# Start Expo
Write-Host "Starting Expo..." -ForegroundColor Green
Write-Host ""
npm start -- --clear

