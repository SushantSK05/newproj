# FIX: Signup Failed - Database Connection Problem

## The Error Message You're Seeing

"Signup failed. Please try again."

**Cause:** MongoDB is not running or not connected.

---

## Solution 1: MongoDB Atlas (EASIEST - 5 Minutes) ✅ RECOMMENDED

### Step-by-Step:

1. **Go to MongoDB Atlas**
   - URL: https://www.mongodb.com/cloud/atlas
   - Click "Register"

2. **Sign Up**
   - Use Google, GitHub, or email
   - Verify email

3. **Create Cluster**
   - Click "Create"
   - Select "M0 Tier" (Free forever)
   - Click "Create"
   - Wait 2-3 minutes

4. **Get Connection String**
   - Click "Connect"
   - Select "MongoDB for VS Code"
   - Copy the connection string

5. **Create Database User**
   - Go to "Database Access" (left menu)
   - "Add New Database User"
   - Username: `admin`
   - Password: `admin123`
   - Click "Add User"

6. **Allow Connections**
   - Go to "Network Access" (left menu)
   - "Add IP Address"
   - "Allow Access from Anywhere"
   - "Confirm"

7. **Update Your .env File**
   - Open: `backend/.env`
   - Replace this line:
   ```
   MONGO_URI=mongodb+srv://admin:admin123@cluster0.XXXXX.mongodb.net/team-task-manager?retryWrites=true&w=majority
   ```
   - Replace `XXXXX` with your cluster name (from Atlas dashboard)

8. **Restart Backend**
   - In backend terminal: Press **Ctrl+C**
   - Type: `npm run dev`
   - Wait for: `✓ Server running on port 5000`

9. **Try Signup Again**
   - Go to: http://localhost:3000
   - Click "Sign up"
   - Try again!

---

## Solution 2: Local MongoDB (Requires Installation)

### For Windows:

1. **Download MongoDB**
   - Go to: https://www.mongodb.com/try/download/community
   - Download "Windows x64 MSI"

2. **Install**
   - Run the .msi file
   - Select "Install MongoDB as a Service"
   - Finish installation
   - MongoDB auto-starts

3. **Verify It's Running**
   - Open PowerShell
   - Type: `mongosh`
   - You should see: `>`
   - Type: `exit` to quit

4. **Restart Backend**
   - In backend terminal: Press **Ctrl+C**
   - Type: `npm run dev`

5. **Try Signup Again**
   - Go to: http://localhost:3000

### For Mac:

```bash
# Using Homebrew
brew tap mongodb/brew
brew install mongodb-community
brew services start mongodb-community
```

### For Linux:

```bash
# Ubuntu/Debian
sudo apt-get install -y mongodb
sudo systemctl start mongodb
```

---

## Testing Your Setup

### To verify MongoDB is working:

**For Local MongoDB:**
```powershell
mongosh
# Should show '>' prompt
# Type: show dbs
# Should list databases
# Type: exit
```

**For MongoDB Atlas:**
- Just try signing up
- If it works, database is connected!

---

## If Still Not Working

### Check Backend Logs

Look at the backend terminal window. You should see ONE of:

**✓ Good:**
```
✓ Server running on port 5000
✓ MongoDB connected successfully
```

**✗ Bad:**
```
✗ MongoDB connection error: connect ECONNREFUSED
```

If you see the error, MongoDB is not running.

### Check Your .env File

```powershell
# Open and verify
cat backend\.env
```

Should contain:
- Either: `MONGO_URI=mongodb://localhost:27017/team-task-manager` (local)
- Or: `MONGO_URI=mongodb+srv://admin:admin123@cluster0.xxxxx...` (Atlas)

### Still Stuck?

1. **MongoDB Atlas is recommended** - requires no installation
2. **Make sure to:**
   - Restart the backend after changing .env
   - Wait for backend to show "✓ Server running"
   - Then try signup again

---

## Quick Reference

| Issue | Solution |
|-------|----------|
| "Signup failed" | Start MongoDB or use Atlas |
| "buffering timed out" | MongoDB not running |
| "ECONNREFUSED" | MongoDB not running |
| "Invalid credentials" | Email already registered or wrong password |

---

## Which Option Should I Choose?

| | Local MongoDB | MongoDB Atlas |
|---|---|---|
| **Setup Time** | 5-10 min | 5 min |
| **Installation** | Yes | No |
| **Availability** | Only when mongod runs | Always available |
| **Best For** | Development | Quick testing |
| **Recommended** | ✅ After first setup | ✅ Quick start |

**TL;DR:** Use MongoDB Atlas for fastest results - just create account and connect!

---

## Success Indicators

When it's working, you'll see:

1. Backend terminal shows:
   ```
   ✓ Server running on port 5000
   ✗ MongoDB connection error: (GONE)
   ```

2. Frontend signup page works without "Connection failed" errors

3. You can successfully sign up and see the dashboard

---

Need more help? Check:
- `MONGODB_ATLAS_QUICK_FIX.md` - Step-by-step MongoDB Atlas
- `MONGODB_SETUP.md` - Detailed local MongoDB setup
- `README.md` - General documentation