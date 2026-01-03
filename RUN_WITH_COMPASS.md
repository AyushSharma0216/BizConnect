# How to Run This Project with MongoDB Compass

This guide will help you set up and run the Entrepreneur Club Platform using MongoDB Compass (local MongoDB).

## Prerequisites
- ✅ Node.js installed (v16 or higher)
- ✅ MongoDB installed locally
- ✅ MongoDB Compass installed

## Step-by-Step Setup

### Step 1: Verify MongoDB is Running

1. **Open MongoDB Compass**
   - Launch MongoDB Compass application
   - If it connects successfully (usually to `mongodb://localhost:27017`), MongoDB is running ✅
   - If it doesn't connect, start MongoDB service:
     - Press `Win + R`, type `services.msc`, press Enter
     - Find "MongoDB" service
     - Right-click → Start (if not running)

### Step 2: Create Environment Files

**Create `server/.env` file:**
```
PORT=4000
MONGO_URI=mongodb://localhost:27017/entrepreneur_club
JWT_SECRET=your-super-secret-jwt-key-change-this-in-production-12345
CLIENT_URL=http://localhost:5173
```

**Create `client/.env` file:**
```
VITE_API_URL=http://localhost:4000
```

### Step 3: Install Dependencies

Open PowerShell in the project root and run:

```powershell
# Install server dependencies
cd server
npm install

# Install client dependencies
cd ../client
npm install
```

### Step 4: Start the Application

You need **TWO terminal windows** running simultaneously:

**Terminal 1 - Backend Server:**
```powershell
cd server
npm run dev
```

You should see:
```
✅ MongoDB connected
🚀 Server running at http://localhost:4000
```

**Terminal 2 - Frontend Client:**
```powershell
cd client
npm run dev
```

You should see:
```
VITE v5.x.x  ready in xxx ms
➜  Local:   http://localhost:5173/
```

### Step 5: Create Admin User

After both servers are running, create an admin account:

**Option A: Using the script (Recommended)**
```powershell
cd server
node create-admin.js
```

Or with custom credentials:
```powershell
node create-admin.js admin@example.com MyPassword123 Admin Name
```

**Option B: Using MongoDB Compass**
1. Open MongoDB Compass
2. Connect to `mongodb://localhost:27017`
3. Select database: `entrepreneur_club`
4. Go to `users` collection
5. Insert a document manually (not recommended - password needs to be hashed)

### Step 6: Access the Application

- **Frontend:** Open http://localhost:5173 in your browser
- **Backend API:** http://localhost:4000
- **Health Check:** http://localhost:4000/health

### Step 7: View Database in MongoDB Compass

1. Open MongoDB Compass
2. Connect to: `mongodb://localhost:27017`
3. You should see the `entrepreneur_club` database
4. Browse collections:
   - `users` - All registered users
   - `events` - Events data
   - `resources` - Resources data
   - `communities` - Community data
   - `posts` - Posts data
   - `messages` - Messages data
   - `payments` - Payment records

## Quick Commands Reference

```powershell
# Start backend (Terminal 1)
cd server
npm run dev

# Start frontend (Terminal 2)
cd client
npm run dev

# Create admin user
cd server
node create-admin.js

# Check if MongoDB is running
mongosh
```

## Troubleshooting

### ❌ "MongoDB connection failed"
- **Solution:** Make sure MongoDB service is running
- Check in Services (`services.msc`) → Start MongoDB service
- Or verify connection in MongoDB Compass first

### ❌ "Cannot find module" errors
- **Solution:** Delete `node_modules` and reinstall
  ```powershell
  cd server
  rm -r node_modules
  npm install
  
  cd ../client
  rm -r node_modules
  npm install
  ```

### ❌ Port 4000 or 5173 already in use
- **Solution:** Change PORT in `server/.env` or kill the process using that port
  ```powershell
  # Find process using port 4000
  netstat -ano | findstr :4000
  # Kill process (replace PID with actual process ID)
  taskkill /PID <PID> /F
  ```

### ❌ CORS errors in browser
- **Solution:** Make sure `CLIENT_URL` in `server/.env` matches your frontend URL
- Default should be: `http://localhost:5173`

### ❌ Database not showing in Compass
- **Solution:** The database is created automatically when you first run the server
- Make sure the server has started successfully at least once
- Refresh MongoDB Compass connection

## Default Admin Credentials (if using script)

After running `node create-admin.js`:
- **Email:** admin@example.com
- **Password:** Admin123!
- **Role:** admin

You can change these by passing arguments:
```powershell
node create-admin.js your-email@example.com YourPassword YourName
```

---

**That's it!** Your application should now be running with MongoDB Compass. 🎉



