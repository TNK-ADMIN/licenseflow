@echo off
echo 🚀 Starting WebSellTool Development Environment...

echo.
echo 📦 Starting Backend (FastAPI)...
start "Backend" cmd /k "cd backend && .\venv\Scripts\activate && uvicorn app.main:app --reload --host 0.0.0.0 --port 8000"

echo.
echo ⏳ Waiting for backend to start...
timeout /t 5 /nobreak > nul

echo.
echo 🎨 Starting Frontend (React)...
start "Frontend" cmd /k "cd frontend && npm run dev"

echo.
echo ✅ Development environment started!
echo.
echo 📱 Access your application:
echo    Frontend: http://localhost:3000
echo    Backend API: http://localhost:8000
echo    API Documentation: http://localhost:8000/docs
echo.
echo ⚠️  Note: You need to set up a database (PostgreSQL) and Redis for full functionality.
echo    For now, the app will run with limited features.
echo.
pause
