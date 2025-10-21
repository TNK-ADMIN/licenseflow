@echo off
echo ========================================
echo    WebSellTool Environment Setup
echo ========================================
echo.

echo [1/6] Checking system requirements...
python --version >nul 2>&1
if errorlevel 1 (
    echo ❌ Python not found! Please install Python 3.11+
    pause
    exit /b 1
)
echo ✅ Python found

node --version >nul 2>&1
if errorlevel 1 (
    echo ❌ Node.js not found! Please install Node.js 18+
    pause
    exit /b 1
)
echo ✅ Node.js found

npm --version >nul 2>&1
if errorlevel 1 (
    echo ❌ npm not found! Please install npm
    pause
    exit /b 1
)
echo ✅ npm found

echo.
echo [2/6] Setting up Backend (FastAPI)...
cd backend

echo Creating Python virtual environment...
python -m venv venv
if errorlevel 1 (
    echo ❌ Failed to create virtual environment
    pause
    exit /b 1
)
echo ✅ Virtual environment created

echo Activating virtual environment...
call venv\Scripts\activate.bat
if errorlevel 1 (
    echo ❌ Failed to activate virtual environment
    pause
    exit /b 1
)
echo ✅ Virtual environment activated

echo Installing Python dependencies...
pip install --upgrade pip
pip install -r requirements.txt
if errorlevel 1 (
    echo ❌ Failed to install Python dependencies
    pause
    exit /b 1
)
echo ✅ Python dependencies installed

echo Creating environment configuration...
if not exist .env (
    copy env.example .env
    echo ✅ Environment file created
) else (
    echo ℹ️ Environment file already exists
)

echo.
echo [3/6] Setting up Frontend (React)...
cd ..\frontend

echo Installing Node.js dependencies...
npm install
if errorlevel 1 (
    echo ❌ Failed to install Node.js dependencies
    pause
    exit /b 1
)
echo ✅ Node.js dependencies installed

echo.
echo [4/6] Creating startup scripts...
cd ..

echo Creating development startup script...
echo @echo off > start-dev.bat
echo echo 🚀 Starting WebSellTool Development Environment... >> start-dev.bat
echo echo. >> start-dev.bat
echo echo 📦 Starting Backend (FastAPI)... >> start-dev.bat
echo start "Backend" cmd /k "cd backend && .\venv\Scripts\activate && uvicorn app.main:app --reload --host 0.0.0.0 --port 8000" >> start-dev.bat
echo echo. >> start-dev.bat
echo echo ⏳ Waiting for backend to start... >> start-dev.bat
echo timeout /t 5 /nobreak ^> nul >> start-dev.bat
echo echo. >> start-dev.bat
echo echo 🎨 Starting Frontend (React)... >> start-dev.bat
echo start "Frontend" cmd /k "cd frontend && npm run dev" >> start-dev.bat
echo echo. >> start-dev.bat
echo echo ✅ Development environment started! >> start-dev.bat
echo echo. >> start-dev.bat
echo echo 📱 Access your application: >> start-dev.bat
echo echo    Frontend: http://localhost:3000 >> start-dev.bat
echo echo    Backend API: http://localhost:8000 >> start-dev.bat
echo echo    API Documentation: http://localhost:8000/docs >> start-dev.bat
echo echo. >> start-dev.bat
echo echo ⚠️  Note: You need to set up a database (PostgreSQL) and Redis for full functionality. >> start-dev.bat
echo echo    For now, the app will run with limited features. >> start-dev.bat
echo echo. >> start-dev.bat
echo pause >> start-dev.bat

echo ✅ Startup script created

echo.
echo [5/6] Testing installation...
cd backend
call venv\Scripts\activate.bat
python -c "import fastapi; print('✅ FastAPI import successful')"
if errorlevel 1 (
    echo ❌ FastAPI test failed
    pause
    exit /b 1
)

cd ..\frontend
npm list react >nul 2>&1
if errorlevel 1 (
    echo ❌ React test failed
    pause
    exit /b 1
)
echo ✅ React test successful

cd ..

echo.
echo [6/6] Setup completed successfully!
echo.
echo ========================================
echo    Setup Summary
echo ========================================
echo ✅ Python virtual environment created
echo ✅ Backend dependencies installed
echo ✅ Frontend dependencies installed
echo ✅ Environment configuration created
echo ✅ Startup scripts created
echo ✅ Installation tested
echo.
echo ========================================
echo    Next Steps
echo ========================================
echo 1. Run: start-dev.bat
echo 2. Open: http://localhost:3000 (Frontend)
echo 3. Open: http://localhost:8000/docs (API Docs)
echo.
echo ========================================
echo    Optional: Full Setup with Database
echo ========================================
echo For full functionality, you can also:
echo 1. Install Docker Desktop
echo 2. Run: docker-compose up -d
echo 3. Run: docker-compose exec backend alembic upgrade head
echo.
echo Press any key to exit...
pause >nul
