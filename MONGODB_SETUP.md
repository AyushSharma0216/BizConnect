# MongoDB Setup Guide

## Option 1: MongoDB Atlas (Cloud - Recommended for Quick Start)

1. **Sign up:** https://www.mongodb.com/cloud/atlas/register
2. **Create Free Cluster:**
   - Choose "M0 Free" tier
   - Select a region close to you
   - Click "Create Cluster" (takes 3-5 minutes)

3. **Create Database User:**
   - Go to "Database Access" → "Add New Database User"
   - Choose "Password" authentication
   - Username: `admin` (or your choice)
   - Password: Generate or create your own (SAVE THIS!)
   - Database User Privileges: "Atlas admin" or "Read and write to any database"
   - Click "Add User"

4. **Whitelist IP Address:**
   - Go to "Network Access" → "Add IP Address"
   - For development: Click "Allow Access from Anywhere" (adds `0.0.0.0/0`)
   - Click "Confirm"

5. **Get Connection String:**
   - Go to "Database" → Click "Connect" on your cluster
   - Choose "Connect your application"
   - Copy the connection string (looks like):
     ```
     mongodb+srv://<username>:<password>@cluster0.xxxxx.mongodb.net/?retryWrites=true&w=majority
     ```
   - Replace `<username>` and `<password>` with your database user credentials
   - Add database name at the end: `/entrepreneur_club`

6. **Update server/.env:**
   ```
   MONGO_URI=mongodb+srv://yourusername:yourpassword@cluster0.xxxxx.mongodb.net/entrepreneur_club?retryWrites=true&w=majority
   ```

## Option 2: Local MongoDB Installation

### Windows:

1. **Download MongoDB Community Server:**
   - https://www.mongodb.com/try/download/community
   - Choose: Windows, MSI package
   - Install with default settings

2. **Start MongoDB Service:**
   - MongoDB usually installs as a Windows Service
   - Check if running: Open "Services" (Win+R → `services.msc`)
   - Look for "MongoDB" service, right-click → "Start" if not running
   - Or set to "Automatic" so it starts on boot

3. **Verify Installation:**
   ```powershell
   mongosh
   ```
   If this works, MongoDB is running!

4. **Update server/.env:**
   ```
   MONGO_URI=mongodb://localhost:27017/entrepreneur_club
   ```

### Alternative: MongoDB via Docker

If you have Docker installed:
```powershell
docker run -d -p 27017:27017 --name mongodb mongo:latest
```

Then use:
```
MONGO_URI=mongodb://localhost:27017/entrepreneur_club
```

## Verify Connection

After setting up, restart your server:
```powershell
cd server
npm run dev
```

You should see:
```
✅ Connected to MongoDB
🚀 Server running on http://localhost:4000
```

If you still see connection errors, check:
- MongoDB service is running (for local)
- Connection string is correct (for Atlas)
- IP whitelist includes your IP (for Atlas)
- Username/password are correct (for Atlas)


