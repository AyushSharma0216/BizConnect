# Quick Fix for Google Sign-In Error

## The Error
"Can't continue with google.com" or "Something went wrong"

## Common Causes & Fixes

### 1. Google Client ID Not Configured

**Check if environment variables are set:**

**client/.env:**
```env
VITE_GOOGLE_CLIENT_ID=your-client-id-here.apps.googleusercontent.com
```

**server/.env:**
```env
GOOGLE_CLIENT_ID=your-client-id-here.apps.googleusercontent.com
```

**Fix:**
1. Create/update `client/.env` file
2. Create/update `server/.env` file
3. Add the Client ID to both files
4. **Restart both servers** (important!)

### 2. Google OAuth Not Set Up

**You need to:**
1. Go to https://console.cloud.google.com/
2. Create OAuth 2.0 credentials
3. Get your Client ID
4. Add it to environment variables

**See `GOOGLE_SIGNIN_SETUP.md` for detailed steps.**

### 3. Authorized Origins Not Set

**In Google Cloud Console:**
1. Go to "APIs & Services" → "Credentials"
2. Click on your OAuth 2.0 Client ID
3. Under "Authorized JavaScript origins", add:
   - `http://localhost:5173`
   - `http://localhost:4000` (if needed)
4. Click "Save"

### 4. OAuth Consent Screen Not Configured

**In Google Cloud Console:**
1. Go to "APIs & Services" → "OAuth consent screen"
2. Configure the consent screen:
   - User Type: External
   - App name: BizConnect
   - Support email: Your email
   - Developer contact: Your email
3. Save and continue through all steps

### 5. Package Not Installed

**Install the backend package:**
```powershell
cd server
npm install google-auth-library
```

Then restart the server.

## Quick Checklist

- [ ] `google-auth-library` installed in server (`npm install google-auth-library`)
- [ ] `VITE_GOOGLE_CLIENT_ID` set in `client/.env`
- [ ] `GOOGLE_CLIENT_ID` set in `server/.env`
- [ ] Both servers restarted after adding env variables
- [ ] OAuth consent screen configured in Google Console
- [ ] Authorized origins include `http://localhost:5173`
- [ ] Client ID is correct (not Client Secret)

## Test After Fix

1. Restart both servers
2. Go to login page
3. Click "Sign in with Google"
4. Should see Google popup (not error)

## Still Not Working?

**Check browser console (F12):**
- Look for error messages
- Check if Google script loads
- Verify Client ID is loaded

**Check server logs:**
- Look for "Google Sign-In is not configured" warning
- Check for token verification errors

---

**Most common issue:** Environment variables not set or servers not restarted! 🔧


