# Fix System PATH for Node.js
# This script forcefully adds Node.js to the User PATH environment variable.

$nodePath = "C:\Program Files\nodejs"
$userEnv = [Environment]::GetEnvironmentVariable("Path", "User")
$machineEnv = [Environment]::GetEnvironmentVariable("Path", "Machine")

Write-Host "Current User Path: $userEnv" -ForegroundColor Gray

if ($userEnv -notlike "*$nodePath*") {
    Write-Host "Node.js not found in User PATH. Adding it..." -ForegroundColor Yellow
    $newPath = "$userEnv;$nodePath"
    [Environment]::SetEnvironmentVariable("Path", $newPath, "User")
    Write-Host "Updated User PATH." -ForegroundColor Green
}
else {
    Write-Host "Node.js already in User PATH." -ForegroundColor Green
}

if ($machineEnv -notlike "*$nodePath*") {
    Write-Host "Node.js not found in System PATH (Machine). (Admin needed to fix)" -ForegroundColor Red
}
else {
    Write-Host "Node.js found in System PATH." -ForegroundColor Green
}

# Also update current session so we can use it immediately without restart
$env:Path = "$env:Path;$nodePath"
Write-Host "Updated current session PATH." -ForegroundColor Cyan

Write-Host "Verifying Node.js..."
node -v
npm -v
