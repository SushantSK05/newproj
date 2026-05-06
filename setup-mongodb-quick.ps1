#!/usr/bin/env powershell
# MongoDB Quick Setup for Windows
# This script will help you set up MongoDB in the fastest way possible

Write-Host ""
Write-Host "======================================" -ForegroundColor Cyan
Write-Host "MongoDB Quick Setup" -ForegroundColor Cyan
Write-Host "======================================" -ForegroundColor Cyan
Write-Host ""

# Option 1: Check if MongoDB is installed locally
Write-Host "Checking for local MongoDB installation..." -ForegroundColor Yellow

$mongoInstalled = $false
$mongodPath = ""

$possiblePaths = @(
    "C:\Program Files\MongoDB\Server\8.0\bin\mongod.exe",
    "C:\Program Files\MongoDB\Server\7.0\bin\mongod.exe",
    "C:\Program Files\MongoDB\Server\6.0\bin\mongod.exe"
)

foreach ($path in $possiblePaths) {
    if (Test-Path $path) {
        $mongoInstalled = $true
        $mongodPath = $path
        Write-Host "✓ Found MongoDB at: $path" -ForegroundColor Green
        break
    }
}

if (-not $mongoInstalled) {
    Write-Host "✗ MongoDB not installed locally" -ForegroundColor Red
    Write-Host ""
    Write-Host "You have TWO options:" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "OPTION 1: Use MongoDB Atlas (Cloud) - FASTEST & EASIEST" -ForegroundColor Green
    Write-Host "  1. Go to: https://www.mongodb.com/cloud/atlas" -ForegroundColor White
    Write-Host "  2. Sign up (use Google or GitHub)" -ForegroundColor White
    Write-Host "  3. Create free M0 cluster" -ForegroundColor White
    Write-Host "  4. Get connection string" -ForegroundColor White
    Write-Host "  5. Update backend\.env file" -ForegroundColor White
    Write-Host "  6. Restart backend" -ForegroundColor White
    Write-Host ""
    Write-Host "OPTION 2: Install MongoDB Locally" -ForegroundColor Green
    Write-Host "  1. Download: https://www.mongodb.com/try/download/community" -ForegroundColor White
    Write-Host "  2. Run installer" -ForegroundColor White
    Write-Host "  3. Select 'Install MongoDB as a Service'" -ForegroundColor White
    Write-Host "  4. Finish installation (MongoDB auto-starts)" -ForegroundColor White
    Write-Host "  5. Re-run this script" -ForegroundColor White
    Write-Host ""
    Write-Host "Press any key to exit..."
    [void][System.Console]::ReadKey($true)
    exit 1
}

# If we get here, MongoDB is installed
Write-Host ""
Write-Host "✓ Starting MongoDB..." -ForegroundColor Green
Write-Host ""

Start-Process -FilePath $mongodPath -WindowStyle Normal -PassThru

Write-Host ""
Write-Host "✓ MongoDB started!" -ForegroundColor Green
Write-Host ""
Write-Host "Now:" -ForegroundColor Yellow
Write-Host "1. Go to backend terminal" -ForegroundColor White
Write-Host "2. Press Ctrl+C to stop it" -ForegroundColor White
Write-Host "3. Type: npm run dev" -ForegroundColor White
Write-Host "4. Go to http://localhost:3000" -ForegroundColor White
Write-Host "5. Try signing up!" -ForegroundColor White
Write-Host ""
Write-Host "Press any key to exit..."
[void][System.Console]::ReadKey($true)