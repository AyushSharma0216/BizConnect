# Fix for ERR_CONNECTION_REFUSED on Page Reload

## The Problem
When you reload a page (like `/about` or `/dashboard`), you get:
```
ERR_CONNECTION_REFUSED
localhost refused to connect
```

## Root Cause
This happens when you're accessing the **wrong URL**. You have TWO servers running:

1. **Frontend (React/Vite)**: `http://localhost:5173` ✅ **USE THIS ONE**
2. **Backend (Express API)**: `http://localhost:4000` ❌ **DON'T USE THIS FOR BROWSING**

## The Solution

### ✅ Always Access the Frontend URL
**Open your website at:** `http://localhost:5173`

**NOT at:** `http://localhost:4000` (this is only for API calls)

### How to Verify Both Servers Are Running

**Terminal 1 - Backend (should show):**
```
✅ MongoDB connected
🚀 Server running at http://localhost:4000
```

**Terminal 2 - Frontend (should show):**
```
VITE v5.x.x  ready in xxx ms
➜  Local:   http://localhost:5173/
```

### If You Still Get Connection Refused

1. **Check if Vite dev server is running:**
   ```powershell
   cd client
   npm run dev
   ```

2. **Clear browser cache:**
   - Press `Ctrl + Shift + Delete`
   - Clear cached images and files
   - Or use Incognito/Private mode

3. **Make sure you're using the correct URL:**
   - ✅ `http://localhost:5173` (frontend)
   - ❌ `http://localhost:4000` (backend API only)

4. **Restart both servers:**
   - Stop both terminals (Ctrl+C)
   - Start backend: `cd server && npm run dev`
   - Start frontend: `cd client && npm run dev`

## Why This Happens

- The **frontend** (port 5173) handles all page routing using React Router
- The **backend** (port 4000) only handles API requests (like `/auth/login`, `/users`, etc.)
- When you reload `/about` on the backend URL (4000), it tries to find that route on the Express server, which doesn't exist
- Vite automatically handles client-side routing, so reloading works fine on port 5173

## Quick Checklist

- [ ] Backend server running on port 4000
- [ ] Frontend server running on port 5173  
- [ ] Accessing `http://localhost:5173` (not 4000)
- [ ] Both terminals show no errors
- [ ] MongoDB is connected

---

**Remember:** Always use `http://localhost:5173` to view your website! 🎯



