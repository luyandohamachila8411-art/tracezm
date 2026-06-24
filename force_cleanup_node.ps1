# Force Clean Node.js Registry Keys
# This script removes ALL Node.js entries from Windows Uninstall registry keys.
# This fixes the "A later version of Node.js is already installed" error.

Write-Host "Scanning registry for Node.js uninstall keys..." -ForegroundColor Cyan

$searchPaths = @(
    "HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall",
    "HKLM:\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall",
    "HKCU:\Software\Microsoft\Windows\CurrentVersion\Uninstall"
)

$found = $false

foreach ($path in $searchPaths) {
    if (Test-Path $path) {
        Get-ChildItem -Path $path -Recurse -ErrorAction SilentlyContinue | ForEach-Object {
            $keyPath = $_.PSPath
            try {
                $props = Get-ItemProperty -Path $keyPath -ErrorAction SilentlyContinue
                
                # Check if DisplayName matches Node.js
                if ($props.DisplayName -like "*Node.js*") {
                    Write-Host "Found Node.js registry entry: $($props.DisplayName)" -ForegroundColor Yellow
                    Write-Host "  Key: $keyPath" -ForegroundColor Gray
                    
                    # Remove the key
                    Remove-Item -Path $keyPath -Recurse -Force -ErrorAction Stop
                    Write-Host "  Successfully removed registry key." -ForegroundColor Green
                    $found = $true
                }
            }
            catch {
                Write-Host "  Error removing $keyPath : $($_.Exception.Message)" -ForegroundColor Red
            }
        }
    }
}

if (-not $found) {
    Write-Host "No Node.js uninstall keys found." -ForegroundColor Gray
}

# Also cleanup the software keys one more time
$nodeKeys = @("HKLM:\SOFTWARE\Node.js", "HKLM:\SOFTWARE\WOW6432Node\Node.js")
foreach ($key in $nodeKeys) {
    if (Test-Path $key) {
        Write-Host "Removing Software key: $key" -ForegroundColor Yellow
        Remove-Item -Path $key -Recurse -Force -ErrorAction SilentlyContinue
    }
}

Write-Host "Registry cleanup complete." -ForegroundColor Cyan
Write-Host "You should now be able to install Node.js." -ForegroundColor Magenta
