# Nuclear Node.js Cleanup
# Uses WMI and Deep Registry Search to remove stuck installations.

$ErrorActionPreference = "SilentlyContinue"

Write-Host "--- STEP 1: WMI Cleanup (This might take a while) ---" -ForegroundColor Cyan
try {
    $products = Get-WmiObject -Class Win32_Product | Where-Object { $_.Name -like "*Node.js*" }
    if ($products) {
        foreach ($p in $products) {
            Write-Host "Found Product via WMI: $($p.Name) (Version: $($p.Version))" -ForegroundColor Yellow
            Write-Host "Attempting to uninstall..."
            $p.Uninstall()
            Write-Host "Done."
        }
    }
    else {
        Write-Host "No Node.js found in WMI." -ForegroundColor Gray
    }
}
catch {
    Write-Host "WMI Error: $($_.Exception.Message)" -ForegroundColor Red
}

Write-Host "`n--- STEP 2: Deep Installer Registry Search ---" -ForegroundColor Cyan
# Searches HKCR\Installer\Products which is where MSI keeps hashed product info
$installerKey = "HKCR:\Installer\Products"
if (Test-Path $installerKey) {
    Get-ChildItem $installerKey -Recurse | ForEach-Object {
        $props = Get-ItemProperty $_.PSPath
        if ($props.ProductName -like "*Node.js*") {
            Write-Host "Found Installer Key: $($_.PSPath)" -ForegroundColor Red
            Write-Host "ProductName: $($props.ProductName)" -ForegroundColor Yellow
            
            Remove-Item $_.PSPath -Recurse -Force
            Write-Host "Deleted." -ForegroundColor Green
        }
    }
}

Write-Host "`n--- STEP 3: User Registry Search (HKCU) ---" -ForegroundColor Cyan
$hkcuKey = "HKCU:\Software\Microsoft\Installer\Products"
if (Test-Path $hkcuKey) {
    Get-ChildItem $hkcuKey -Recurse | ForEach-Object {
        $props = Get-ItemProperty $_.PSPath
        if ($props.ProductName -like "*Node.js*") {
            Write-Host "Found HKCU Key: $($_.PSPath)" -ForegroundColor Red
            Remove-Item $_.PSPath -Recurse -Force
            Write-Host "Deleted." -ForegroundColor Green
        }
    }
}

Write-Host "`n--- Cleanup Finished ---" -ForegroundColor Magenta
Write-Host "Please try installing Node.js again." -ForegroundColor Cyan
