# Permanent Fix for ERR_CONNECTION_REFUSED on Reload

## The Problem
Every time you reload the website, you get `ERR_CONNECTION_REFUSED`. This happens because the dev server stops or crashes.

## Root Causes
1. **Dev server not running** - The Vite dev server stopped
2. **Port conflicts** - Another process is using port 5173
3. **Syntax errors** - Code errors causing the server to crash
4. **Browser cache** - Old cached files causing issues

## Permanent Solutions

### Solution 1: Use the Startup Scripts (Easiest)

**Windows PowerShell:**
```powershell
.\start-dev.ps1
```

**Windows Command Prompt:**
```cmd
start-dev.bat
```

This will:
- ✅ Start both servers automatically
- ✅ Open them in separate windows
- ✅ Keep them running
- ✅ Show you the correct URLs

### Solution 2: Manual Start (If scripts don't work)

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

**IMPORTANT:** Keep both terminals open! Don't close them.

### Solution 3: Check What's Running

**Check if port 5173 is in use:**
```powershell
netstat -ano | findstr :5173
```

**Check if port 4000 is in use:**
```powershell
netstat -ano | findstr :4000
```

**Kill a process using a port (if needed):**
```powershell
# Find the PID from netstat, then:
taskkill /PID <PID> /F
```

### Solution 4: Always Use the Correct URL

**✅ CORRECT:** `http://localhost:5173` (Frontend - Use this!)

**❌ WRONG:** `http://localhost:4000` (Backend API only - Don't browse here!)

### Solution 5: Clear Browser Cache

1. Press `Ctrl + Shift + Delete`
2. Select "Cached images and files"
3. Click "Clear data"
4. Or use **Incognito/Private mode**

## Prevention Tips

### 1. Don't Close the Terminal Windows
- Keep both server terminals open while developing
- Closing them stops the servers

### 2. Check Terminal for Errors
- Look for red error messages in the terminals
- Fix any syntax errors immediately
- Restart servers after fixing errors

### 3. Use Browser DevTools
- Press `F12` to open Developer Tools
- Check the Console tab for errors
- Fix JavaScript errors that might crash the server

### 4. Restart After Code Changes
If you modify:
- `vite.config.js` → Restart frontend server
- `server/src/index.js` → Restart backend server
- `.env` files → Restart both servers

## Quick Troubleshooting

### Server Won't Start?

1. **Check Node.js:**
   ```powershell
   node --version
   ```
   Should show v16 or higher

2. **Reinstall dependencies:**
   ```powershell
   cd server
   rm -r node_modules
   npm install
   
   cd ../client
   rm -r node_modules
   npm install
   ```

3. **Check for syntax errors:**
   - Look at terminal output
   - Fix any red error messages
   - Restart servers

### Still Getting ERR_CONNECTION_REFUSED?

1. ✅ Both servers running? (Check terminals)
2. ✅ Using `http://localhost:5173`? (Not 4000)
3. ✅ Browser cache cleared?
4. ✅ No port conflicts?
5. ✅ No syntax errors in code?

## Success Checklist

- [ ] Backend server running (Terminal 1 shows "Server running at http://localhost:4000")
- [ ] Frontend server running (Terminal 2 shows "Local: http://localhost:5173/")
- [ ] Using `http://localhost:5173` in browser
- [ ] Can navigate between pages
- [ ] Reload works on all pages
- [ ] No errors in browser console (F12)
- [ ] No errors in terminal windows

---

## Quick Start Commands

**Start everything:**
```powershell
.\start-dev.ps1
```

**Or manually:**
```powershell
# Terminal 1
cd server
npm run dev

# Terminal 2 (new window)
cd client
npm run dev
```

**Then open:** `http://localhost:5173`

---

**Remember:** The dev servers must be running for the website to work! 🚀



