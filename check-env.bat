@echo off
echo ========================================
echo    WebSellTool Environment Check
echo ========================================
echo.

echo [1/5] Checking Python...
python --version 2>nul
if errorlevel 1 (
    echo ❌ Python not found
    echo    Please install Python 3.11+ from: https://python.org
) else (
    echo ✅ Python found
)

echo.
echo [2/5] Checking Node.js...
node --version 2>nul
if errorlevel 1 (
    echo ❌ Node.js not found
    echo    Please install Node.js 18+ from: https://nodejs.org
) else (
    echo ✅ Node.js found
)

echo.
echo [3/5] Checking npm...
npm --version 2>nul
if errorlevel 1 (
    echo ❌ npm not found
    echo    npm should come with Node.js
) else (
    echo ✅ npm found
)

echo.
echo [4/5] Checking Docker...
docker --version 2>nul
if errorlevel 1 (
    echo ❌ Docker not found
    echo    Optional: Install Docker Desktop from: https://docker.com
) else (
    echo ✅ Docker found
)

echo.
echo [5/5] Checking project setup...
if exist backend\venv (
    echo ✅ Backend virtual environment exists
) else (
    echo ❌ Backend virtual environment not found
    echo    Run: setup.bat
)

if exist frontend\node_modules (
    echo ✅ Frontend dependencies installed
) else (
    echo ❌ Frontend dependencies not found
    echo    Run: setup.bat
)

if exist backend\.env (
    echo ✅ Environment configuration exists
) else (
    echo ❌ Environment configuration not found
    echo    Run: setup.bat
)

echo.
echo ========================================
echo    Quick Setup Commands
echo ========================================
echo For basic setup: setup.bat
echo For Docker setup: setup-docker.bat
echo To start development: start-dev.bat
echo.
pause
