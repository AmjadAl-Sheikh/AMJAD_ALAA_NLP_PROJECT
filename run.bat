@echo off
REM run.bat - Script to start both frontend and backend (Windows)

echo 🚀 PPU AI Chatbot - Startup Script
echo ====================================

REM Check if Node.js is installed
where node >nul 2>nul
if %errorlevel% neq 0 (
    echo ❌ Node.js is not installed. Please install it first.
    exit /b 1
)

for /f "tokens=*" %%i in ('node --version') do set NODE_VERSION=%%i
echo ✓ Node.js version: %NODE_VERSION%

echo.
echo 📦 Starting Backend Server...
cd backend
start "Backend - PPU Chatbot" cmd /k npm run dev
echo ✓ Backend started

echo.
echo ⏳ Waiting for backend to be ready...
timeout /t 3 /nobreak

echo.
echo 🎨 Starting Frontend Server...
cd ..
start "Frontend - PPU Chatbot" cmd /k npm run dev
echo ✓ Frontend started

echo.
echo ════════════════════════════════════════
echo ✅ Both servers are starting!
echo ════════════════════════════════════════
echo.
echo 📱 Frontend: http://localhost:5173
echo 🔌 Backend:  http://localhost:5000
echo 📚 API:      http://localhost:5000/api
echo.
echo Windows will open new terminal windows for each server.
echo.
