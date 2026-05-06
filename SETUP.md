# Setup Instructions - Team Task Manager

## Prerequisites
- Node.js (v14+)
- MongoDB (local or Atlas cloud)

## Option 1: Use MongoDB Atlas (Cloud - Recommended for Quick Start)

1. Go to https://www.mongodb.com/cloud/atlas
2. Create a free account
3. Create a cluster
4. Get the connection string
5. Update `.env` file with your connection string:
   ```
   MONGO_URI=mongodb+srv://username:password@cluster0.mongodb.net/team-task-manager?retryWrites=true&w=majority
   ```

## Option 2: Use Local MongoDB

### On Windows:
1. Download MongoDB Community: https://www.mongodb.com/try/download/community
2. Install it
3. Start MongoDB:
   ```
   mongod
   ```
4. Update `.env` to:
   ```
   MONGO_URI=mongodb://localhost:27017/team-task-manager
   ```

## Setup Backend

```bash
cd backend
npm install
npm run dev
```

The backend will run on `http://localhost:5000`

## Setup Frontend

In a new terminal:

```bash
cd frontend
npm install
npm start
```

The frontend will run on `http://localhost:3000`

## Default Test Credentials

After signup, use these:
- **Email**: test@example.com
- **Password**: Test@123456
- **Role**: Choose Admin or Member

## Troubleshooting

### MongoDB Connection Error
- Make sure MongoDB is running (`mongod` command)
- Or use a valid MongoDB Atlas connection string
- Check your internet connection if using Atlas

### CORS Errors
- Backend is on port 5000
- Frontend is on port 3000
- Both are configured to allow each other

### Port Already in Use
- Backend (5000): `netstat -ano | findstr :5000`
- Frontend (3000): `netstat -ano | findstr :3000`

## API Testing

Test the APIs using Postman or curl:

```bash
# Register
curl -X POST http://localhost:5000/api/auth/register \
  -H "Content-Type: application/json" \
  -d '{"name":"John","email":"john@test.com","password":"Test@123456","role":"Member"}'

# Login
curl -X POST http://localhost:5000/api/auth/login \
  -H "Content-Type: application/json" \
  -d '{"email":"john@test.com","password":"Test@123456"}'
```