# Diagnostic script to check your setup
# Run this to see what's wrong

Write-Host "🔍 Checking Your Setup..." -ForegroundColor Cyan
Write-Host ""

# Check Node.js
Write-Host "1. Checking Node.js..." -ForegroundColor Yellow
try {
    $nodeVersion = node --version
    Write-Host "   ✅ Node.js version: $nodeVersion" -ForegroundColor Green
} catch {
    Write-Host "   ❌ Node.js is NOT installed!" -ForegroundColor Red
    Write-Host "   Install from: https://nodejs.org/" -ForegroundColor Yellow
    exit 1
}

# Check if in correct directory
Write-Host ""
Write-Host "2. Checking project structure..." -ForegroundColor Yellow
if (Test-Path "server") {
    Write-Host "   ✅ server/ folder exists" -ForegroundColor Green
} else {
    Write-Host "   ❌ server/ folder NOT found!" -ForegroundColor Red
    Write-Host "   Make sure you're in the project root directory" -ForegroundColor Yellow
    exit 1
}

if (Test-Path "client") {
    Write-Host "   ✅ client/ folder exists" -ForegroundColor Green
} else {
    Write-Host "   ❌ client/ folder NOT found!" -ForegroundColor Red
    Write-Host "   Make sure you're in the project root directory" -ForegroundColor Yellow
    exit 1
}

# Check environment files
Write-Host ""
Write-Host "3. Checking environment files..." -ForegroundColor Yellow
if (Test-Path "server\.env") {
    Write-Host "   ✅ server/.env exists" -ForegroundColor Green
} else {
    Write-Host "   ❌ server/.env NOT found!" -ForegroundColor Red
    Write-Host "   Create server/.env with:" -ForegroundColor Yellow
    Write-Host "   PORT=4000" -ForegroundColor Gray
    Write-Host "   MONGO_URI=mongodb://localhost:27017/entrepreneur_club" -ForegroundColor Gray
    Write-Host "   JWT_SECRET=your-secret-key" -ForegroundColor Gray
    Write-Host "   CLIENT_URL=http://localhost:5173" -ForegroundColor Gray
}

if (Test-Path "client\.env") {
    Write-Host "   ✅ client/.env exists" -ForegroundColor Green
} else {
    Write-Host "   ❌ client/.env NOT found!" -ForegroundColor Red
    Write-Host "   Create client/.env with:" -ForegroundColor Yellow
    Write-Host "   VITE_API_URL=http://localhost:4000" -ForegroundColor Gray
}

# Check dependencies
Write-Host ""
Write-Host "4. Checking dependencies..." -ForegroundColor Yellow
if (Test-Path "server\node_modules") {
    Write-Host "   ✅ server/node_modules exists" -ForegroundColor Green
} else {
    Write-Host "   ❌ server/node_modules NOT found!" -ForegroundColor Red
    Write-Host "   Run: cd server && npm install" -ForegroundColor Yellow
}

if (Test-Path "client\node_modules") {
    Write-Host "   ✅ client/node_modules exists" -ForegroundColor Green
} else {
    Write-Host "   ❌ client/node_modules NOT found!" -ForegroundColor Red
    Write-Host "   Run: cd client && npm install" -ForegroundColor Yellow
}

# Check ports
Write-Host ""
Write-Host "5. Checking ports..." -ForegroundColor Yellow
$port5173 = netstat -ano | findstr :5173
$port4000 = netstat -ano | findstr :4000

if ($port5173) {
    Write-Host "   ⚠️  Port 5173 is in use" -ForegroundColor Yellow
    Write-Host "   You may need to stop the process using this port" -ForegroundColor Gray
} else {
    Write-Host "   ✅ Port 5173 is available" -ForegroundColor Green
}

if ($port4000) {
    Write-Host "   ⚠️  Port 4000 is in use" -ForegroundColor Yellow
    Write-Host "   You may need to stop the process using this port" -ForegroundColor Gray
} else {
    Write-Host "   ✅ Port 4000 is available" -ForegroundColor Green
}

# Summary
Write-Host ""
Write-Host "📋 Summary:" -ForegroundColor Cyan
Write-Host "   If you see any ❌ errors above, fix them first." -ForegroundColor Yellow
Write-Host "   Then try starting the servers:" -ForegroundColor Yellow
Write-Host ""
Write-Host "   Terminal 1: cd server && npm run dev" -ForegroundColor White
Write-Host "   Terminal 2: cd client && npm run dev" -ForegroundColor White
Write-Host ""
Write-Host "   Then open: http://localhost:5173" -ForegroundColor Green
Write-Host ""



