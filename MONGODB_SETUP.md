# MongoDB Setup Guide for Team Task Manager

## Important: MongoDB Must Be Running!

The application requires MongoDB to function. Choose one of these options:

## Option 1: MongoDB Community (Local) - Recommended for Development

### Windows Installation:

1. **Download MongoDB Community**
   - Visit: https://www.mongodb.com/try/download/community
   - Select your Windows version and download
   
2. **Install MongoDB**
   - Run the installer
   - Choose "Install MongoDB as a Service" (recommended)
   - Installation path: `C:\Program Files\MongoDB\Server\8.0` (or latest version)
   
3. **Start MongoDB**
   
   **Option A: Using Windows Service (Already Running)**
   - MongoDB starts automatically as a Windows service
   - Check: Open Services (services.msc) and look for "MongoDB"
   
   **Option B: Manual Start (In PowerShell as Admin)**
   ```powershell
   mongod
   ```
   
   **Option C: From Installed Location**
   ```powershell
   "C:\Program Files\MongoDB\Server\8.0\bin\mongod.exe"
   ```

4. **Verify MongoDB is Running**
   ```powershell
   mongosh
   ```
   Should open MongoDB shell showing `>` prompt

## Option 2: MongoDB Docker (If Docker is Installed)

```powershell
# Pull MongoDB image
docker pull mongo:latest

# Run MongoDB container
docker run -d -p 27017:27017 --name mongodb mongo:latest

# Check if running
docker ps
```

## Option 3: MongoDB Atlas (Cloud) - Requires Internet

1. Go to https://www.mongodb.com/cloud/atlas
2. Create free account
3. Create cluster (free tier available)
4. Get connection string
5. Update `.env`:
   ```
   MONGO_URI=mongodb+srv://username:password@cluster0.mongodb.net/team-task-manager?retryWrites=true&w=majority
   ```

## Quick Start After MongoDB is Running

```powershell
# Terminal 1: Start Backend
cd backend
npm run dev

# Terminal 2: Start Frontend
cd frontend
npm start
```

Then open: http://localhost:3000

## Testing Connection

Test if MongoDB is running:
```powershell
# In PowerShell
mongosh

# In mongo shell
> show dbs
```

You should see a list of databases. If not, MongoDB is not running.

## Troubleshooting

### "MongoDB is not running"
- Make sure you ran `mongod` or MongoDB service is started
- Check Windows Services: Search for "Services" and look for "MongoDB"

### Port 27017 Already in Use
```powershell
# Find what's using port 27017
netstat -ano | findstr :27017

# If needed, use different port
mongod --port 27018
# Then update .env: MONGO_URI=mongodb://localhost:27018/team-task-manager
```

### Connection Refused
- MongoDB service might not be running
- Try: `mongod` in a new PowerShell window as Administrator

### Still Not Working?
1. Restart your computer (MongoDB service might not have started)
2. Uninstall and reinstall MongoDB
3. Try MongoDB Atlas (cloud option) - no installation needed