# Copy and paste this ENTIRE block into PowerShell

cd "C:\games\New folder (2)"
$env:EXPO_NO_METRO_LAZY = "1"
Remove-Item -Recurse -Force .expo -ErrorAction SilentlyContinue
Write-Host "Starting Expo with Windows fix..." -ForegroundColor Green
npm start -- --clear

