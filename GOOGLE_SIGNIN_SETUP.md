# Google Sign-In Setup Guide

## Overview
Google Sign-In has been added to the login page. Users can now log in using their Google account, and their account will be automatically created in the database if it doesn't exist.

## Setup Steps

### Step 1: Create Google OAuth Credentials

1. **Go to Google Cloud Console:**
   - Visit: https://console.cloud.google.com/
   - Sign in with your Google account

2. **Create a New Project (or select existing):**
   - Click on project dropdown at the top
   - Click "New Project"
   - Enter project name: "BizConnect" (or your choice)
   - Click "Create"

3. **Enable Google+ API:**
   - Go to "APIs & Services" → "Library"
   - Search for "Google+ API" or "Google Identity Services"
   - Click "Enable"

4. **Create OAuth 2.0 Credentials:**
   - Go to "APIs & Services" → "Credentials"
   - Click "Create Credentials" → "OAuth client ID"
   - If prompted, configure OAuth consent screen first:
     - User Type: External (or Internal if using Google Workspace)
     - App name: "BizConnect"
     - User support email: Your email
     - Developer contact: Your email
     - Click "Save and Continue"
     - Scopes: Keep default, click "Save and Continue"
     - Test users: Add your email (for testing)
     - Click "Save and Continue"

5. **Create OAuth Client ID:**
   - Application type: **Web application**
   - Name: "BizConnect Web Client"
   - **Authorized JavaScript origins:**
     - Add: `http://localhost:5173` (for development)
     - Add: `http://localhost:4000` (for backend if needed)
     - Add your production URL when deploying
   - **Authorized redirect URIs:**
     - Add: `http://localhost:5173` (for development)
     - Add your production URL when deploying
   - Click "Create"

6. **Copy Credentials:**
   - You'll see a popup with your Client ID and Client Secret
   - **Copy both** - you'll need them for environment variables

### Step 2: Install Required Packages

**Backend (server):**
```powershell
cd server
npm install google-auth-library
```

**Frontend (client):**
No additional packages needed - using Google Identity Services via script tag.

### Step 3: Update Environment Variables

**server/.env:**
```env
PORT=4000
MONGO_URI=mongodb://localhost:27017/entrepreneur_club
JWT_SECRET=your-super-secret-jwt-key-change-this-in-production-12345
CLIENT_URL=http://localhost:5173
GOOGLE_CLIENT_ID=your-google-client-id-here.apps.googleusercontent.com
```

**client/.env:**
```env
VITE_API_URL=http://localhost:4000
VITE_GOOGLE_CLIENT_ID=your-google-client-id-here.apps.googleusercontent.com
```

**Important:** 
- Use the **same Client ID** in both files
- The Client ID is public and safe to expose in frontend
- **Never** put the Client Secret in the frontend!

### Step 4: Restart Servers

After updating environment variables:

```powershell
# Terminal 1 - Backend
cd server
npm run dev

# Terminal 2 - Frontend
cd client
npm run dev
```

### Step 5: Test Google Sign-In

1. Go to login page: `http://localhost:5173/login`
2. Click "Sign in with Google" button
3. Select your Google account
4. Grant permissions
5. You should be logged in and redirected to dashboard

## How It Works

1. **User clicks "Sign in with Google"**
   - Google Identity Services script loads
   - Google Sign-In popup appears

2. **User selects Google account**
   - Google returns an ID token
   - Token is sent to backend `/auth/google` endpoint

3. **Backend verifies token**
   - Verifies token with Google
   - Extracts user info (email, name, etc.)

4. **User created/updated in database**
   - If user exists: Updates Google ID if needed
   - If new user: Creates account with Google info
   - Auto-activates account (status: "active")

5. **JWT token generated**
   - Backend creates JWT token
   - Token returned to frontend
   - User is logged in

## Features

✅ **Automatic Account Creation** - New users are created automatically
✅ **Account Linking** - Existing email accounts can link Google
✅ **Auto-Activation** - Google users are auto-activated (no approval needed)
✅ **Seamless Integration** - Works with existing authentication system
✅ **Database Storage** - User data stored in MongoDB

## Troubleshooting

### "Google Sign-In not configured"
- Check if `VITE_GOOGLE_CLIENT_ID` is set in `client/.env`
- Restart frontend server after adding env variable

### "Google login failed"
- Check if `GOOGLE_CLIENT_ID` is set in `server/.env`
- Verify Client ID matches in both files
- Check browser console for errors
- Verify OAuth consent screen is configured

### "Failed to load Google Sign-In"
- Check internet connection
- Verify Google Identity Services script loads
- Check browser console for script errors

### "Invalid token" error
- Verify Client ID is correct
- Check authorized origins in Google Console
- Make sure you're using the correct Client ID (not Client Secret)

## Security Notes

- ✅ Client ID is safe to expose in frontend
- ❌ Never expose Client Secret
- ✅ Tokens are verified server-side
- ✅ Users are stored securely in MongoDB
- ✅ JWT tokens used for authentication

## Production Deployment

When deploying to production:

1. **Update Google Console:**
   - Add production URL to Authorized JavaScript origins
   - Add production URL to Authorized redirect URIs

2. **Update Environment Variables:**
   - Set production URLs in `.env` files
   - Use production Client ID (or create separate one)

3. **Test:**
   - Test Google Sign-In on production
   - Verify user creation works
   - Check database for new users

---

**Need help?** Check the browser console (F12) and server logs for error messages.


