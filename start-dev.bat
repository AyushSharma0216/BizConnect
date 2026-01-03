@echo off
REM Batch script to start both servers
REM Run this script to start both frontend and backend servers

echo.
echo 🚀 Starting Entrepreneur Club Platform...
echo.

REM Check if Node.js is installed
node --version >nul 2>&1
if errorlevel 1 (
    echo ❌ Node.js is not installed. Please install Node.js first.
    pause
    exit /b 1
)

echo ✅ Node.js is installed
echo.
echo 📦 Make sure MongoDB is running (if using local MongoDB)
echo.
echo 🔧 Starting Backend Server (Port 4000)...
start "Backend Server - Port 4000" cmd /k "cd server && echo Backend Server - Port 4000 && echo Press Ctrl+C to stop && npm run dev"

REM Wait a bit for backend to start
timeout /t 3 /nobreak >nul

echo 🎨 Starting Frontend Server (Port 5173)...
start "Frontend Server - Port 5173" cmd /k "cd client && echo Frontend Server - Port 5173 && echo Press Ctrl+C to stop && npm run dev"

echo.
echo ✅ Both servers are starting in separate windows!
echo.
echo 📝 Important URLs:
echo    Frontend: http://localhost:5173
echo    Backend:  http://localhost:4000
echo.
echo 💡 To stop servers, close the command windows or press Ctrl+C in each window
echo.
echo ⏳ Waiting for servers to start...
timeout /t 5 /nobreak >nul
echo ✅ Servers should be ready now!
echo    Open http://localhost:5173 in your browser
echo.
pause



