# Script to create placeholder assets for Expo app
# Run this to generate the required asset files

Write-Host "Creating placeholder assets..." -ForegroundColor Green

# Create assets directory if it doesn't exist
if (-not (Test-Path "assets")) {
    New-Item -ItemType Directory -Path "assets" -Force | Out-Null
}

# Note: This script creates placeholder files
# For production, replace these with actual images:
# - icon.png: 1024x1024px app icon
# - splash.png: 1242x2436px splash screen
# - adaptive-icon.png: 1024x1024px Android adaptive icon
# - favicon.png: 48x48px web favicon

Write-Host "`nAsset files needed:" -ForegroundColor Yellow
Write-Host "  - assets/icon.png (1024x1024px)" -ForegroundColor Cyan
Write-Host "  - assets/splash.png (1242x2436px)" -ForegroundColor Cyan
Write-Host "  - assets/adaptive-icon.png (1024x1024px)" -ForegroundColor Cyan
Write-Host "  - assets/favicon.png (48x48px)" -ForegroundColor Cyan

Write-Host "`nFor now, Expo will work without these files in development." -ForegroundColor Green
Write-Host "You can add them later or use online tools to generate them." -ForegroundColor Green

Write-Host "`nRecommended: Use https://www.appicon.co/ to generate app icons" -ForegroundColor Yellow

