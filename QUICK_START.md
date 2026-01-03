# Quick Start Guide

## 🚀 Start Everything with One Click

### Option 1: Use Startup Script (Recommended)

**Windows:**
- Double-click `start-dev.bat` 
- OR run: `.\start-dev.ps1` in PowerShell

This will automatically start both servers in separate windows!

### Option 2: Manual Start

**Terminal 1 - Backend:**
```powershell
cd server
npm run dev
```

**Terminal 2 - Frontend:**
```powershell
cd client
npm run dev
```

## ✅ Verify Servers Are Running

**Backend Terminal Should Show:**
```
✅ MongoDB connected
🚀 Server running at http://localhost:4000
```

**Frontend Terminal Should Show:**
```
VITE v5.x.x  ready in xxx ms
➜  Local:   http://localhost:5173/
```

## 🌐 Open Your Website

**Open in browser:** `http://localhost:5173`

**NOT:** `http://localhost:4000` (this is the API server, not the website)

## ⚠️ Important Notes

1. **Keep both terminal windows open!** Closing them stops the servers.

2. **Always use port 5173** for browsing the website.

3. **If you get ERR_CONNECTION_REFUSED:**
   - Check if both servers are running
   - Make sure you're using `http://localhost:5173`
   - Clear browser cache (Ctrl + Shift + Delete)
   - Restart both servers

4. **After making code changes:**
   - Vite auto-reloads (no restart needed)
   - Backend auto-reloads with nodemon (no restart needed)
   - If you change config files, restart servers

## 🛑 Stop Servers

Press `Ctrl + C` in each terminal window, or close the windows.

---

**Need help?** See `PERMANENT_FIX_RELOAD.md` for detailed troubleshooting.



