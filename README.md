# Team Task Manager

A full-stack web application for team task management with authentication, role-based access control, project management, and task tracking.

## Tech Stack

- **Frontend**: React.js with Tailwind CSS
- **Backend**: Node.js + Express.js
- **Database**: MongoDB with Mongoose ODM
- **Authentication**: JWT-based authentication

## ⚠️ Important: MongoDB Must Be Running First!

Before starting the application, you MUST have MongoDB installed and running.

### Quick Start with Scripts

Windows users can use the provided startup scripts:

1. **Start Everything at Once**
   ```
   start-all.bat
   ```
   This will open 3 new windows for MongoDB, Backend, and Frontend.

2. **Or Start Each Separately**
   ```
   start-mongodb.bat    (or start-mongodb.ps1)
   start-backend.bat
   start-frontend.bat
   ```

### Manual Startup

1. **Install MongoDB** - See [MONGODB_SETUP.md](MONGODB_SETUP.md)

2. **Start MongoDB**
   ```bash
   mongod
   ```

3. **Start Backend** (new terminal)
   ```bash
   cd backend
   npm install
   npm run dev
   ```

4. **Start Frontend** (new terminal)
   ```bash
   cd frontend
   npm install
   npm start
   ```

Then open: `http://localhost:3000`

## Features

- User registration and login
- Role-based access control (Admin/Member)
- Project creation and management
- Task creation, assignment, and status updates
- Dashboard with task statistics
- Responsive UI
- Error handling and validation
- Token-based authentication

## Default Credentials (After First Signup)

Once you create an account, use those credentials to login:
- Email: your-email@example.com
- Password: Your secure password
- Role: Admin or Member

## API Documentation

### Authentication

- `POST /api/auth/register` - Register a new user
- `POST /api/auth/login` - Login user

### Users

- `GET /api/users` - Get all users (Admin only)
- `GET /api/users/:id` - Get user by ID

### Projects

- `POST /api/projects` - Create a new project (Admin only)
- `GET /api/projects` - Get all projects
- `GET /api/projects/:id` - Get project by ID
- `PUT /api/projects/:id` - Update project (Admin only)
- `DELETE /api/projects/:id` - Delete project (Admin only)

### Tasks

- `POST /api/tasks` - Create a new task (Admin only)
- `GET /api/tasks` - Get all tasks
- `GET /api/tasks/:id` - Get task by ID
- `PUT /api/tasks/:id` - Update task
- `DELETE /api/tasks/:id` - Delete task (Admin only)

## Environment Variables

Create a `.env` file in the `backend` folder:

```
MONGO_URI=mongodb://localhost:27017/team-task-manager
JWT_SECRET=team_task_manager_jwt_secret_2026
PORT=5000
```

## Project Structure

```
team-task-manager/
├── backend/
│   ├── controllers/      # Business logic
│   ├── middleware/       # Auth & role middleware
│   ├── models/          # Database schemas
│   ├── routes/          # API endpoints
│   ├── .env            # Environment variables
│   ├── server.js       # Main server file
│   └── package.json
├── frontend/
│   ├── public/         # Static files
│   ├── src/
│   │   ├── components/ # React components
│   │   ├── pages/      # Page components
│   │   ├── utils/      # Utilities (API, helpers)
│   │   ├── App.js
│   │   └── index.js
│   └── package.json
├── SETUP.md            # Detailed setup guide
├── MONGODB_SETUP.md    # MongoDB installation guide
├── start-all.bat       # Start all services (Windows)
├── start-backend.bat   # Start backend (Windows)
├── start-frontend.bat  # Start frontend (Windows)
└── README.md
```

## Troubleshooting

### MongoDB Connection Error
- Make sure MongoDB is running (`mongod` command or Windows Service)
- See [MONGODB_SETUP.md](MONGODB_SETUP.md) for detailed instructions

### Port Already in Use
- Backend (5000): `netstat -ano | findstr :5000`
- Frontend (3000): `netstat -ano | findstr :3000`

### CORS Errors
- Backend is configured to accept requests from `http://localhost:3000`
- Check that both servers are running

### Login/Signup Failed
- Make sure MongoDB is running
- Check backend console for error messages
- Try clearing browser cache and cookies

## Testing API with Postman

1. **Register User**
   ```
   POST http://localhost:5000/api/auth/register
   Content-Type: application/json
   
   {
     "name": "John Doe",
     "email": "john@example.com",
     "password": "Test@123456",
     "role": "Member"
   }
   ```

2. **Login**
   ```
   POST http://localhost:5000/api/auth/login
   Content-Type: application/json
   
   {
     "email": "john@example.com",
     "password": "Test@123456"
   }
   ```

3. **Get Tasks (with Bearer token)**
   ```
   GET http://localhost:5000/api/tasks
   Authorization: Bearer <your_token_from_login>
   ```

## License

MIT