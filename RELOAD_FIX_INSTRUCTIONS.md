# Fix: Website Not Working After Reload

## Quick Fix Steps

### Step 1: Stop Both Servers
Press `Ctrl + C` in both terminal windows to stop the servers.

### Step 2: Clear Browser Cache
- Press `Ctrl + Shift + Delete` (or `Cmd + Shift + Delete` on Mac)
- Select "Cached images and files"
- Click "Clear data"
- **OR** use Incognito/Private browsing mode

### Step 3: Restart Both Servers

**Terminal 1 - Backend:**
```powershell
cd server
npm run dev
```

Wait until you see:
```
✅ MongoDB connected
🚀 Server running at http://localhost:4000
```

**Terminal 2 - Frontend:**
```powershell
cd client
npm run dev
```

Wait until you see:
```
VITE v5.x.x  ready in xxx ms
➜  Local:   http://localhost:5173/
```

### Step 4: Open the Correct URL

**✅ CORRECT:** Open `http://localhost:5173` in your browser

**❌ WRONG:** Do NOT use `http://localhost:4000` (this is the API server)

### Step 5: Test Reload

1. Navigate to any page (e.g., `/about`, `/events`, `/dashboard`)
2. Press `F5` or `Ctrl + R` to reload
3. The page should reload correctly ✅

## Why This Happens

When you reload a page in a Single Page Application (SPA):
- The browser requests that specific path from the server
- Vite's dev server automatically serves `index.html` for all routes
- React Router then handles the routing on the client side

If you see "ERR_CONNECTION_REFUSED", it usually means:
1. ❌ You're accessing `localhost:4000` instead of `localhost:5173`
2. ❌ The Vite dev server isn't running
3. ❌ Browser cache is causing issues

## Still Not Working?

### Check 1: Verify Both Servers Are Running
```powershell
# Check if port 5173 is in use (frontend)
netstat -ano | findstr :5173

# Check if port 4000 is in use (backend)
netstat -ano | findstr :4000
```

### Check 2: Try a Different Browser
- Chrome
- Firefox
- Edge
- Or use Incognito/Private mode

### Check 3: Check Browser Console
1. Press `F12` to open Developer Tools
2. Go to "Console" tab
3. Look for any red error messages
4. Share the errors if you need help

### Check 4: Verify You're Using the Right URL
- ✅ Frontend: `http://localhost:5173`
- ✅ Backend API: `http://localhost:4000` (only for API calls, not browsing)

## Common Mistakes

❌ **Mistake 1:** Opening `http://localhost:4000/about`
- This tries to find `/about` on the Express server, which doesn't exist
- **Fix:** Use `http://localhost:5173/about` instead

❌ **Mistake 2:** Not restarting after config changes
- After updating `vite.config.js`, you must restart the dev server
- **Fix:** Stop and restart `npm run dev` in the client folder

❌ **Mistake 3:** Browser cache
- Old cached files can cause routing issues
- **Fix:** Clear cache or use Incognito mode

## Success Indicators

✅ Both terminals show no errors
✅ You can navigate between pages
✅ Reloading any page works
✅ No "ERR_CONNECTION_REFUSED" errors
✅ Browser console shows no routing errors

---

**Remember:** Always use `http://localhost:5173` to view your website! 🎯



