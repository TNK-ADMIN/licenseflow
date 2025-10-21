@echo off
echo ========================================
echo    LicenseFlow Git Repository Setup
echo ========================================
echo.

echo [1/4] Initializing Git repository...
git init
if errorlevel 1 (
    echo ❌ Failed to initialize Git repository
    pause
    exit /b 1
)
echo ✅ Git repository initialized

echo.
echo [2/4] Adding all files...
git add .
if errorlevel 1 (
    echo ❌ Failed to add files
    pause
    exit /b 1
)
echo ✅ Files added to staging

echo.
echo [3/4] Creating initial commit...
git commit -m "feat: initial commit - LicenseFlow professional software licensing platform

- FastAPI backend with license generation and activation
- React frontend with modern UI/UX
- Stripe payment integration
- Admin dashboard for license management
- Docker support for easy deployment
- Comprehensive documentation and setup scripts"
if errorlevel 1 (
    echo ❌ Failed to create initial commit
    pause
    exit /b 1
)
echo ✅ Initial commit created

echo.
echo [4/4] Setting up branch structure...
git branch -M main
git checkout -b develop
echo ✅ Branch structure created (main, develop)

echo.
echo ========================================
echo    Git Setup Completed!
echo ========================================
echo ✅ Repository initialized
echo ✅ Files committed
echo ✅ Branches created (main, develop)
echo.
echo ========================================
echo    Next Steps
echo ========================================
echo 1. Create repository on GitHub: https://github.com/new
echo 2. Repository name: licenseflow
echo 3. Description: Professional software licensing platform with automated license generation, secure activation, and payment processing
echo 4. Make it public
echo 5. Don't initialize with README (we already have one)
echo 6. Run the following commands:
echo.
echo    git remote add origin https://github.com/YOUR_USERNAME/licenseflow.git
echo    git push -u origin main
echo    git push -u origin develop
echo.
echo ========================================
echo    Repository Information
echo ========================================
echo Name: licenseflow
echo Description: Professional software licensing platform
echo Topics: software-licensing, fastapi, react, stripe, docker, license-management
echo.
echo Press any key to exit...
pause >nul
