# Simple Fix - Follow These Steps

## 🎯 Quick Fix (5 Minutes)

### Step 1: Run Diagnostic
```powershell
.\check-setup.ps1
```

This will tell you what's wrong.

---

### Step 2: Start Servers (Manual Method)

**Open TWO PowerShell windows:**

**Window 1:**
```powershell
cd "C:\Users\omsha\OneDrive\Desktop\Entrepreneur Project\server"
npm run dev
```

**Window 2:**
```powershell
cd "C:\Users\omsha\OneDrive\Desktop\Entrepreneur Project\client"
npm run dev
```

**Wait until you see:**
- Window 1: `🚀 Server running at http://localhost:4000`
- Window 2: `➜  Local:   http://localhost:5173/`

---

### Step 3: Open Website

**Open in browser:** `http://localhost:5173`

**IMPORTANT:** Use port **5173**, NOT 4000!

---

## ❌ If It Still Doesn't Work

### Check 1: Are Both Windows Still Open?
- Both PowerShell windows must stay open
- Closing them stops the servers

### Check 2: What Error Do You See?
- Copy the exact error message
- Check which window shows the error (backend or frontend)

### Check 3: Common Issues

**"Port already in use":**
```powershell
# Kill process on port 5173
netstat -ano | findstr :5173
taskkill /PID <number> /F
```

**"Cannot find module":**
```powershell
cd server
npm install
cd ../client
npm install
```

**"MongoDB connection failed":**
- Open MongoDB Compass
- If it doesn't connect, start MongoDB service

---

## 📞 Tell Me:

1. What error message do you see? (copy exact text)
2. Which step failed? (Step 1, 2, or 3)
3. What do the PowerShell windows show?

---

## ✅ Success Looks Like:

- ✅ Two PowerShell windows open
- ✅ Window 1 shows: "Server running at http://localhost:4000"
- ✅ Window 2 shows: "Local: http://localhost:5173/"
- ✅ Browser opens `http://localhost:5173` and shows the website
- ✅ You can navigate and reload pages

**If you have all these ✅, it's working!**



