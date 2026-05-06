@echo off
REM MongoDB Setup Helper - Windows

echo.
echo ====================================
echo MongoDB Setup Helper
echo ====================================
echo.

REM Check if MongoDB is installed
setlocal enabledelayedexpansion

set "found=0"

REM Check standard installation paths
for %%A in (
    "C:\Program Files\MongoDB\Server\8.0\bin\mongod.exe"
    "C:\Program Files\MongoDB\Server\7.0\bin\mongod.exe"
    "C:\Program Files\MongoDB\Server\6.0\bin\mongod.exe"
) do (
    if exist %%A (
        set "found=1"
        set "mongod=%%A"
        goto :found_mongo
    )
)

:found_mongo
if %found%==1 (
    echo.
    echo Found MongoDB installed!
    echo.
    echo Starting MongoDB...
    echo.
    start "" %mongod%
    echo.
    echo MongoDB is starting...
    echo.
    timeout /t 3
    echo.
    echo Next steps:
    echo 1. Go to backend terminal (if not open, open new PowerShell)
    echo 2. Type: cd backend
    echo 3. Type: npm run dev
    echo 4. Go to http://localhost:3000
    echo 5. Try signing up!
    echo.
    pause
) else (
    echo.
    echo MongoDB is NOT installed locally.
    echo.
    echo SOLUTION: Use MongoDB Atlas (Cloud - No Installation!)
    echo.
    echo Follow the guide: MONGODB_ATLAS_SETUP.md
    echo.
    echo Quick steps:
    echo 1. Go to: https://www.mongodb.com/cloud/atlas
    echo 2. Sign up (Google/GitHub easiest)
    echo 3. Create free M0 cluster (wait 2 minutes)
    echo 4. Create user: admin / admin123
    echo 5. Get connection string
    echo 6. Update backend\.env
    echo 7. Restart backend
    echo 8. Try signing up!
    echo.
    echo OR: Download MongoDB locally:
    echo https://www.mongodb.com/try/download/community
    echo.
    pause
)