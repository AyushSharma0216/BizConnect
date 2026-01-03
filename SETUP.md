# Setup Guide

## Quick Start

### 1. Install Dependencies
```powershell
# Client
cd client
npm install

# Server
cd ../server
npm install
```

### 2. Environment Variables

**server/.env** (create if doesn't exist):
```
PORT=4000
MONGO_URI=mongodb://localhost:27017/entrepreneur_club
JWT_SECRET=your-super-secret-jwt-key-change-this-in-production
CLIENT_URL=http://localhost:5173
```

**client/.env** (create if doesn't exist):
```
VITE_API_URL=http://localhost:4000
```

### 3. MongoDB Setup

**Option A: Local MongoDB**
1. Install MongoDB Community Edition: https://www.mongodb.com/try/download/community
2. Start MongoDB service (usually runs automatically on Windows)
3. Use: `mongodb://localhost:27017/entrepreneur_club`

**Option B: MongoDB Atlas (Cloud - Free)**
1. Sign up at https://www.mongodb.com/cloud/atlas
2. Create a free cluster
3. Get connection string from "Connect" → "Connect your application"
4. Replace `<password>` with your database password
5. Use format: `mongodb+srv://username:password@cluster.mongodb.net/entrepreneur_club`

### 4. Run the Project

**Terminal 1 - Server:**
```powershell
cd server
npm run dev
```

**Terminal 2 - Client:**
```powershell
cd client
npm run dev
```

### 5. Create Admin User

After MongoDB is connected, you need to create an admin user. You can:

**Option A: Use MongoDB Compass or mongo shell:**
```javascript
// In MongoDB shell or Compass
use entrepreneur_club
db.users.insertOne({
  name: "Admin",
  email: "admin@example.com",
  passwordHash: "$2a$10$...", // Use bcrypt to hash a password
  role: "admin",
  status: "active"
})
```

**Option B: Register normally, then update in database:**
1. Register a new account through the website
2. In MongoDB, find the user and update:
   ```javascript
   db.users.updateOne(
     { email: "your-email@example.com" },
     { $set: { role: "admin", status: "active" } }
   )
   ```

### 6. Access the App

- **Frontend:** http://localhost:5173
- **Backend API:** http://localhost:4000
- **Health Check:** http://localhost:4000/health

## Troubleshooting

### "Cannot find module" errors
- Delete `node_modules` and `package-lock.json`
- Run `npm install` again

### MongoDB connection errors
- Check if MongoDB is running: `mongosh` or check Windows Services
- Verify MONGO_URI in `.env` file
- For Atlas: Check IP whitelist (add 0.0.0.0/0 for development)

### Port already in use
- Change PORT in `server/.env`
- Or kill the process using port 4000

### CORS errors
- Make sure CLIENT_URL in `server/.env` matches your frontend URL
- Default: `http://localhost:5173`


