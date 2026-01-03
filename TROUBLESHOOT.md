# Troubleshooting Guide - Step by Step

## 🔍 What's Not Working?

Please tell me which of these applies:

1. ❌ **Startup scripts don't run** (start-dev.bat or start-dev.ps1)
2. ❌ **Servers won't start** (npm run dev fails)
3. ❌ **Website shows ERR_CONNECTION_REFUSED**
4. ❌ **Website loads but reload doesn't work**
5. ❌ **Something else** (please describe)

---

## 🛠️ Step-by-Step Fix

### Step 1: Check if Node.js is Installed

Open PowerShell and run:
```powershell
node --version
```

**If you see an error:**
- Install Node.js from https://nodejs.org/
- Restart your computer after installation

**If you see a version (like v18.x.x):**
- ✅ Node.js is installed, continue to Step 2

---

### Step 2: Check if Ports Are Available

Run these commands to check if ports are in use:

```powershell
# Check port 5173 (frontend)
netstat -ano | findstr :5173

# Check port 4000 (backend)
netstat -ano | findstr :4000
```

**If you see output:**
- A process is using the port
- Kill it: `taskkill /PID <number> /F` (replace <number> with the PID from netstat)

**If you see nothing:**
- ✅ Ports are free, continue to Step 3

---

### Step 3: Check Environment Files

**Check if `server/.env` exists:**
```powershell
cd server
dir .env
```

**If it doesn't exist, create it:**
```powershell
# Create server/.env file with this content:
PORT=4000
MONGO_URI=mongodb://localhost:27017/entrepreneur_club
JWT_SECRET=your-super-secret-jwt-key-change-this-in-production-12345
CLIENT_URL=http://localhost:5173
```

**Check if `client/.env` exists:**
```powershell
cd ../client
dir .env
```

**If it doesn't exist, create it:**
```powershell
# Create client/.env file with this content:
VITE_API_URL=http://localhost:4000
```

---

### Step 4: Install Dependencies

**Backend:**
```powershell
cd server
npm install
```

**Frontend:**
```powershell
cd ../client
npm install
```

**If you see errors:**
- Delete `node_modules` folder
- Delete `package-lock.json`
- Run `npm install` again

---

### Step 5: Start Servers Manually

**Open TWO separate PowerShell windows:**

**Window 1 - Backend:**
```powershell
cd "C:\Users\omsha\OneDrive\Desktop\Entrepreneur Project\server"
npm run dev
```

**Wait for this message:**
```
✅ MongoDB connected
🚀 Server running at http://localhost:4000
```

**If you see MongoDB error:**
- Make sure MongoDB is running
- Check MongoDB Compass can connect
- Verify MONGO_URI in server/.env is correct

**Window 2 - Frontend:**
```powershell
cd "C:\Users\omsha\OneDrive\Desktop\Entrepreneur Project\client"
npm run dev
```

**Wait for this message:**
```
VITE v5.x.x  ready in xxx ms
➜  Local:   http://localhost:5173/
```

**If you see errors:**
- Check the error message
- Common issues:
  - Port already in use → Kill the process (Step 2)
  - Missing dependencies → Run `npm install` again
  - Syntax errors → Check the file mentioned in error

---

### Step 6: Open the Website

**Open in browser:** `http://localhost:5173`

**NOT:** `http://localhost:4000` ❌

**If you see ERR_CONNECTION_REFUSED:**
1. Check if both servers are running (look at the PowerShell windows)
2. Make sure you're using port 5173, not 4000
3. Clear browser cache (Ctrl + Shift + Delete)
4. Try a different browser or Incognito mode

---

### Step 7: Test Reload

1. Navigate to any page (e.g., `/about`)
2. Press F5 to reload
3. Should work without errors ✅

**If reload doesn't work:**
- Make sure you're on `http://localhost:5173/about` (not 4000)
- Check browser console (F12) for errors
- Both servers must be running

---

## 🚨 Common Errors and Fixes

### Error: "Cannot find module"
**Fix:**
```powershell
cd server
rm -r node_modules
npm install

cd ../client
rm -r node_modules
npm install
```

### Error: "Port already in use"
**Fix:**
```powershell
# Find the process
netstat -ano | findstr :5173
# Kill it (replace PID)
taskkill /PID <PID> /F
```

### Error: "MongoDB connection failed"
**Fix:**
1. Open MongoDB Compass
2. Check if it connects
3. If not, start MongoDB service:
   - Win + R → `services.msc`
   - Find "MongoDB" → Right-click → Start

### Error: "EADDRINUSE: address already in use"
**Fix:**
- Another process is using the port
- Kill it using Step 2 above

---

## 📞 Still Not Working?

Please provide:
1. **What error message do you see?** (copy the exact text)
2. **Which step failed?** (Step 1-7)
3. **What do the terminal windows show?** (screenshot or copy text)
4. **What happens when you try to start the servers?**

---

## ✅ Quick Checklist

- [ ] Node.js installed (`node --version` works)
- [ ] Ports 4000 and 5173 are free
- [ ] `server/.env` file exists with correct values
- [ ] `client/.env` file exists with correct values
- [ ] Dependencies installed (`npm install` in both folders)
- [ ] MongoDB is running (check MongoDB Compass)
- [ ] Backend server running (shows "Server running at http://localhost:4000")
- [ ] Frontend server running (shows "Local: http://localhost:5173/")
- [ ] Using `http://localhost:5173` in browser (not 4000)
- [ ] Browser cache cleared

---

**Run through these steps and let me know where it fails!** 🔧



