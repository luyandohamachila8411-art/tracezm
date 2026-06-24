# Find and Nuke Node.js v24.13.0
# Searches for the specific Uninstall string or ProductCode for Node.js v24.13.0

Write-Host "Searching for Node.js v24.13.0 in Registry..." -ForegroundColor Cyan

$searchPaths = @(
    "HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall",
    "HKLM:\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall",
    "HKCU:\Software\Microsoft\Windows\CurrentVersion\Uninstall"
)

foreach ($path in $searchPaths) {
    if (Test-Path $path) {
        Get-ChildItem -Path $path -Recurse -ErrorAction SilentlyContinue | ForEach-Object {
            $keyPath = $_.PSPath
            try {
                $props = Get-ItemProperty -Path $keyPath -ErrorAction SilentlyContinue
                
                # Check for Node.js AND version 24
                if (($props.DisplayName -like "*Node.js*") -and ($props.DisplayVersion -like "*24.*")) {
                    Write-Host "FOUND BLOCKED VERSION!" -ForegroundColor Red
                    Write-Host "  Name: $($props.DisplayName)" -ForegroundColor Yellow
                    Write-Host "  Version: $($props.DisplayVersion)" -ForegroundColor Yellow
                    Write-Host "  Key: $keyPath" -ForegroundColor Gray
                    Write-Host "  UninstallString: $($props.UninstallString)" -ForegroundColor Gray
                    
                    # Try to parse GUID from UninstallString (e.g., MsiExec.exe /I{GUID})
                    if ($props.UninstallString -match "\{([a-fA-F0-9-]{36})\}") {
                        $guid = $matches[1]
                        Write-Host "  Detected GUID: {$guid}" -ForegroundColor Magenta
                        
                        Write-Host "  Attempting to force delete registry key..." -ForegroundColor Red
                        Remove-Item -Path $keyPath -Recurse -Force -ErrorAction Stop
                        Write-Host "  Registry key deleted." -ForegroundColor Green
                    }
                }
            }
            catch {
                # Ignore errors
            }
        }
    }
}

Write-Host "Search complete." -ForegroundColor Cyan
