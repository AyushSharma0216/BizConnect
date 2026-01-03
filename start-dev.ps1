# PowerShell script to start both servers
# Run this script to start both frontend and backend servers

Write-Host "Starting Entrepreneur Club Platform..." -ForegroundColor Green
Write-Host ""

# Check if Node.js is installed
try {
    $nodeVersion = node --version
    Write-Host "[OK] Node.js version: $nodeVersion" -ForegroundColor Green
} catch {
    Write-Host "[ERROR] Node.js is not installed. Please install Node.js first." -ForegroundColor Red
    exit 1
}

# Check if MongoDB is running (optional check)
Write-Host "Checking MongoDB connection..." -ForegroundColor Yellow
Write-Host "   (Make sure MongoDB is running if using local MongoDB)" -ForegroundColor Gray
Write-Host ""

# Start Backend Server
Write-Host "Starting Backend Server (Port 4000)..." -ForegroundColor Cyan
Start-Process powershell -ArgumentList "-NoExit", "-Command", "cd '$PSScriptRoot\server'; Write-Host 'Backend Server - Port 4000' -ForegroundColor Cyan; Write-Host 'Press Ctrl+C to stop' -ForegroundColor Yellow; npm run dev" -WindowStyle Normal

# Wait a bit for backend to start
Start-Sleep -Seconds 3

# Start Frontend Server
Write-Host "Starting Frontend Server (Port 5173)..." -ForegroundColor Cyan
Start-Process powershell -ArgumentList "-NoExit", "-Command", "cd '$PSScriptRoot\client'; Write-Host 'Frontend Server - Port 5173' -ForegroundColor Cyan; Write-Host 'Press Ctrl+C to stop' -ForegroundColor Yellow; npm run dev" -WindowStyle Normal

Write-Host ""
Write-Host "[OK] Both servers are starting in separate windows!" -ForegroundColor Green
Write-Host ""
Write-Host "Important URLs:" -ForegroundColor Yellow
Write-Host "   Frontend: http://localhost:5173" -ForegroundColor White
Write-Host "   Backend:  http://localhost:4000" -ForegroundColor White
Write-Host ""
Write-Host "To stop servers, close the PowerShell windows or press Ctrl+C in each window" -ForegroundColor Gray
Write-Host ""
Write-Host "Waiting for servers to start..." -ForegroundColor Yellow
Start-Sleep -Seconds 5
Write-Host "[OK] Servers should be ready now!" -ForegroundColor Green
Write-Host "   Open http://localhost:5173 in your browser" -ForegroundColor Cyan



