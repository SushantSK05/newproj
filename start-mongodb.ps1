# MongoDB Startup Script for Team Task Manager
# Usage: powershell -ExecutionPolicy Bypass -File start-mongodb.ps1

Write-Host ""
Write-Host "====================================" -ForegroundColor Cyan
Write-Host "MongoDB Startup Script" -ForegroundColor Cyan
Write-Host "====================================" -ForegroundColor Cyan
Write-Host ""

# Try to find MongoDB installation
$mongodPaths = @(
    "mongod",
    "C:\Program Files\MongoDB\Server\8.0\bin\mongod.exe",
    "C:\Program Files\MongoDB\Server\7.0\bin\mongod.exe",
    "C:\Program Files\MongoDB\Server\6.0\bin\mongod.exe"
)

$found = $false
$mongodPath = ""

foreach ($path in $mongodPaths) {
    try {
        $result = & where.exe $path 2>$null
        if ($result) {
            $mongodPath = $result[0]
            $found = $true
            break
        }
    } catch {}
    
    if (Test-Path $path) {
        $mongodPath = $path
        $found = $true
        break
    }
}

if (-not $found) {
    Write-Host "ERROR: MongoDB not found!" -ForegroundColor Red
    Write-Host ""
    Write-Host "Please install MongoDB first:" -ForegroundColor Yellow
    Write-Host "https://www.mongodb.com/try/download/community" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "Or check if MongoDB is installed in a different location." -ForegroundColor Yellow
    Write-Host ""
    Read-Host "Press Enter to exit"
    exit 1
}

Write-Host "Found MongoDB: $mongodPath" -ForegroundColor Green
Write-Host ""
Write-Host "Starting MongoDB..." -ForegroundColor Green
Write-Host ""

& "$mongodPath"

if ($LASTEXITCODE -ne 0) {
    Write-Host ""
    Write-Host "ERROR: Failed to start MongoDB" -ForegroundColor Red
    Write-Host "Exit Code: $LASTEXITCODE" -ForegroundColor Red
    Read-Host "Press Enter to exit"
}
