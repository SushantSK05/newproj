# QUICK START - Team Task Manager

## ⚠️ IMPORTANT: Read This First!

Your application is almost ready! But there's ONE critical thing missing: **MongoDB Database**

Currently:
- ✓ Backend running on port 5000
- ✓ Frontend running on port 3000
- ✗ MongoDB NOT running (This is why you see "Connection Refused")

## Step 1: Install MongoDB (Choose One)

### Option A: Windows Installer (Recommended - Easiest)

1. Go to: https://www.mongodb.com/try/download/community
2. Select "Windows" and download the installer
3. Run the installer (.msi file)
4. Choose "Install MongoDB as a Service"
5. Click through and complete installation
6. **MongoDB will start automatically as a Windows service**

### Option B: Use Docker (If you have Docker)

```powershell
docker run -d -p 27017:27017 --name mongodb mongo:latest
```

### Option C: Manual Download (Advanced)

See MONGODB_SETUP.md for detailed instructions

## Step 2: Verify MongoDB is Running

After installation, check if MongoDB is running:

```powershell
# Open PowerShell and type:
mongosh
```

If you see a `>` prompt, MongoDB is running! Type `exit` to quit.

## Step 3: Test the Application

Now that MongoDB is running:

1. Go to **http://localhost:3000** in Chrome
2. Click **"Sign up"**
3. Fill in the form:
   - Name: John Doe
   - Email: john@example.com
   - Password: Test@123456
   - Role: Member
4. Click **"Sign up"**
5. You should see the **Dashboard** ✓

## If It Still Doesn't Work

### Symptom: "Login failed" or "Signup failed"

**Solution:**
1. Open terminal and run: `mongosh`
2. If it doesn't connect, MongoDB is not running
3. If you installed MongoDB, run: `mongod` in a new PowerShell window
4. Wait 10 seconds, then try signing up again

### Symptom: "Connection refused"

**Solution:**
1. MongoDB service didn't start automatically
2. Try these in PowerShell (as Administrator):
   ```powershell
   # Check if MongoDB service exists
   Get-Service MongoDB
   
   # Start the service
   Start-Service MongoDB
   ```

### Symptom: Port 27017 is already in use

**Solution:**
```powershell
netstat -ano | findstr :27017
```

If something else is using it, either:
- Uninstall that application
- Use a different port (change .env file)

## Step 4: Use the Application

Once logged in, you can:

- **Admin Users:**
  - Create projects
  - Add team members
  - Create and assign tasks
  - Delete projects and tasks

- **Member Users:**
  - View assigned projects
  - View and update their task status

## File Structure Explained

```
C:\Users\Admin\Desktop\new project\
│
├── backend/              # Node.js + Express server
│   ├── .env             # Database credentials (MongoDB URI here)
│   └── server.js        # Main backend file
│
├── frontend/            # React app
│   └── src/            # React components and pages
│
├── start-all.bat       # QUICK START: Click this to start everything!
├── start-mongodb.bat   # Start MongoDB
├── start-backend.bat   # Start Backend (port 5000)
├── start-frontend.bat  # Start Frontend (port 3000)
│
├── README.md           # Full documentation
├── SETUP.md           # Detailed setup
└── MONGODB_SETUP.md   # MongoDB guide
```

## Easiest Way to Start Everything (Windows)

**Double-click:** `start-all.bat`

This will automatically:
1. Start MongoDB
2. Start Backend (port 5000)
3. Start Frontend (port 3000)

Then go to: http://localhost:3000

## Still Having Issues?

1. **Check MongoDB is Running:**
   ```powershell
   mongosh
   # If it shows '>', MongoDB is running
   ```

2. **Check Backend is Running:**
   - Go to: http://localhost:5000/api/users
   - Should see an error (that's okay - means server is running)

3. **Check Frontend is Running:**
   - Go to: http://localhost:3000
   - Should see login page

4. **Check Ports:**
   ```powershell
   # Check port 3000
   netstat -ano | findstr :3000
   
   # Check port 5000
   netstat -ano | findstr :5000
   
   # Check port 27017 (MongoDB)
   netstat -ano | findstr :27017
   ```

## Next Steps After Signup

1. Create your first project (if Admin)
2. Create tasks
3. Assign tasks to team members
4. Update task status
5. Monitor progress on dashboard

## Support

If you need help:
1. Check MONGODB_SETUP.md
2. Check backend terminal for error messages
3. Open browser console (F12) to see frontend errors
4. Read README.md for full documentation

## MongoDB Atlas Alternative (No Installation)

If you don't want to install MongoDB locally:

1. Go to https://www.mongodb.com/cloud/atlas
2. Create free account
3. Create a cluster
4. Get connection string
5. Update `backend/.env`:
   ```
   MONGO_URI=mongodb+srv://username:password@cluster0.mongodb.net/team-task-manager?retryWrites=true&w=majority
   ```
6. Restart backend
7. Done!

---

**You're all set! 🚀**

Install MongoDB → Start servers → Go to http://localhost:3000