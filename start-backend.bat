@echo off
REM Backend Startup Script

echo.
echo ====================================
echo Starting Backend Server
echo ====================================
echo.
echo Make sure MongoDB is running!
echo.

cd backend
npm run dev

pause