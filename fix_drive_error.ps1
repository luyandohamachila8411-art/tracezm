# Fix "Invalid Drive" Error for Node.js
# This script searches for Node.js registry keys pointing to D:\ and removes them.

Write-Host "Searching for Node.js registry keys pointing to invalid drives..." -ForegroundColor Cyan

$invalidDrive = "D:\"
$searchPaths = @(
    "HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall",
    "HKLM:\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall",
    "HKLM:\SOFTWARE\Node.js",
    "HKLM:\SOFTWARE\WOW6432Node\Node.js",
    "HKCU:\Software\Microsoft\Windows\CurrentVersion\Uninstall"
)

foreach ($path in $searchPaths) {
    if (Test-Path $path) {
        Get-ChildItem -Path $path -Recurse -ErrorAction SilentlyContinue | ForEach-Object {
            $keyPath = $_.PSPath
            try {
                $props = Get-ItemProperty -Path $keyPath -ErrorAction SilentlyContinue
                
                # Check DisplayName to ensure it's Node.js
                if ($props.DisplayName -like "*Node.js*") {
                    
                    # Check InstallLocation or UninstallString for D:\
                    if ($props.InstallLocation -like "*$invalidDrive*" -or $props.UninstallString -like "*$invalidDrive*") {
                        Write-Host "Found invalid Node.js entry at: $keyPath" -ForegroundColor Red
                        Write-Host "  InstallLocation: $($props.InstallLocation)" -ForegroundColor Gray
                        
                        # Remove the key
                        Remove-Item -Path $keyPath -Recurse -Force -ErrorAction Stop
                        Write-Host "  Successfully removed registry key." -ForegroundColor Green
                    }
                }
            }
            catch {
                Write-Host "  Error checking/removing $keyPath : $($_.Exception.Message)" -ForegroundColor DarkGray
            }
        }
    }
}

# Also check for the specific 'Node.js' key that defines InstallPath
$nodeKeys = @("HKLM:\SOFTWARE\Node.js", "HKLM:\SOFTWARE\WOW6432Node\Node.js")
foreach ($key in $nodeKeys) {
    if (Test-Path $key) {
        $props = Get-ItemProperty -Path $key -ErrorAction SilentlyContinue
        if ($props.InstallPath -like "*$invalidDrive*") {
            Write-Host "Found invalid Node.js InstallPath at: $key" -ForegroundColor Red
            Remove-Item -Path $key -Recurse -Force -ErrorAction Stop
            Write-Host "  Successfully removed Node.js registry key." -ForegroundColor Green
        }
    }
}

Write-Host "Registry cleanup complete." -ForegroundColor Cyan
Write-Host "Please try running the Node.js installer again." -ForegroundColor Magenta
