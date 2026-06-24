# Download and Install Node.js
$Url = "https://nodejs.org/dist/v22.14.0/node-v22.14.0-x64.msi"
$InstallerPath = "$env:TEMP\node-v22.14.0-x64.msi"

Write-Host "Downloading Node.js LTS..." -ForegroundColor Cyan
Invoke-WebRequest -Uri $Url -OutFile $InstallerPath

Write-Host "Starting Installer..." -ForegroundColor Green
Write-Host "Please follow the prompts on the screen." -ForegroundColor Yellow
Start-Process -FilePath "msiexec.exe" -ArgumentList "/i $InstallerPath" -Wait

Write-Host "Installation process finished." -ForegroundColor Green
Write-Host "Please restart your terminal to verify installation." -ForegroundColor Magenta
