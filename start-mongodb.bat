@echo off
REM MongoDB Startup Script for Team Task Manager

echo.
echo ====================================
echo MongoDB Startup Script
echo ====================================
echo.

REM Try to find MongoDB installation
for /f "tokens=*" %%i in ('where mongod 2^>nul') do (
    set MONGOD_PATH=%%i
    goto :found
)

REM If not found in PATH, check default installation
if exist "C:\Program Files\MongoDB\Server\8.0\bin\mongod.exe" (
    set MONGOD_PATH=C:\Program Files\MongoDB\Server\8.0\bin\mongod.exe
    goto :found
)

if exist "C:\Program Files\MongoDB\Server\7.0\bin\mongod.exe" (
    set MONGOD_PATH=C:\Program Files\MongoDB\Server\7.0\bin\mongod.exe
    goto :found
)

echo ERROR: MongoDB not found!
echo.
echo Please install MongoDB first:
echo https://www.mongodb.com/try/download/community
echo.
echo Or if you have MongoDB installed in a different location,
echo update this script with the correct path.
echo.
pause
exit /b 1

:found
echo Found MongoDB: %MONGOD_PATH%
echo.
echo Starting MongoDB...
echo.
"%MONGOD_PATH%"

pause