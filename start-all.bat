@echo off
REM Master Startup Script for Team Task Manager
REM This will open multiple terminal windows for different services

echo.
echo ====================================
echo Team Task Manager - Startup
echo ====================================
echo.
echo Starting all services...
echo.

REM Start MongoDB (in new window)
echo Starting MongoDB...
start "MongoDB" cmd.exe /k "powershell -ExecutionPolicy Bypass -File start-mongodb.ps1"

REM Wait a bit for MongoDB to start
timeout /t 3 /nobreak

REM Start Backend (in new window)
echo Starting Backend...
start "Backend" cmd.exe /k "cd backend && npm run dev"

REM Wait a bit for Backend to start
timeout /t 3 /nobreak

REM Start Frontend (in new window)
echo Starting Frontend...
start "Frontend" cmd.exe /k "cd frontend && npm start"

echo.
echo ====================================
echo All services started!
echo ====================================
echo.
echo Frontend: http://localhost:3000
echo Backend:  http://localhost:5000
echo MongoDB:  localhost:27017
echo.
echo Press any key to close this window...
pause >nul