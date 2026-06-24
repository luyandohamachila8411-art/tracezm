# Deep Clean Node.js
Write-Host "Starting Deep Clean of Node.js..." -ForegroundColor Cyan

# Define paths to clean
$pathsToClean = @(
    "C:\Program Files\nodejs",
    "C:\Program Files (x86)\nodejs",
    "$env:APPDATA\npm",
    "$env:APPDATA\npm-cache",
    "$env:LOCALAPPDATA\npm",
    "$env:LOCALAPPDATA\npm-cache",
    "$env:USERPROFILE\.npmrc",
    "$env:USERPROFILE\.node_repl_history",
    "$env:USERPROFILE\.ts_node"
)

foreach ($path in $pathsToClean) {
    if (Test-Path $path) {
        Write-Host "Removing $path..." -ForegroundColor Yellow
        try {
            Remove-Item -Recurse -Force $path -ErrorAction Stop
            Write-Host "Successfully removed $path" -ForegroundColor Green
        }
        catch {
            Write-Host "Failed to remove $path. You may need to restart your computer or close programs using it." -ForegroundColor Red
            Write-Host $_.Exception.Message -ForegroundColor Gray
        }
    }
    else {
        Write-Host "$path not found (Clean)" -ForegroundColor Gray
    }
}

# Attempt to correct Environment Variables (User Path)
Write-Host "Checking User PATH environment variable..." -ForegroundColor Cyan
$userPath = [Environment]::GetEnvironmentVariable("Path", "User")
if ($userPath -like "*nodejs*") {
    Write-Host "Found nodejs in User Path. Attempting to remove..." -ForegroundColor Yellow
    $newPath = ($userPath -split ";" | Where-Object { $_ -notlike "*nodejs*" -and $_ -notlike "*npm*" }) -join ";"
    [Environment]::SetEnvironmentVariable("Path", $newPath, "User")
    Write-Host "Updated User Path." -ForegroundColor Green
}

# Attempt to correct Environment Variables (System Path - might fail without Admin, but worth trying if elevated)
Write-Host "Checking System PATH environment variable..." -ForegroundColor Cyan
try {
    $sysPath = [Environment]::GetEnvironmentVariable("Path", "Machine")
    if ($sysPath -like "*nodejs*") {
        Write-Host "Found nodejs in System Path. Attempting to remove..." -ForegroundColor Yellow
        $newSysPath = ($sysPath -split ";" | Where-Object { $_ -notlike "*nodejs*" -and $_ -notlike "*npm*" }) -join ";"
        [Environment]::SetEnvironmentVariable("Path", $newSysPath, "Machine")
        Write-Host "Updated System Path." -ForegroundColor Green
    }
}
catch {
    Write-Host "Could not check/update System PATH (Requires Admin). This is expected." -ForegroundColor Gray
}

Write-Host "Deep clean complete." -ForegroundColor Green
Write-Host "Please RESTART your computer before trying to install Node.js again." -ForegroundColor Magenta
