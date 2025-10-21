@echo off
echo ========================================
echo    LicenseFlow GitHub Setup
echo ========================================
echo.

echo This script will help you set up LicenseFlow on GitHub
echo with a professional repository structure.
echo.

set /p CONTINUE="Continue? (y/n): "
if /i not "%CONTINUE%"=="y" (
    echo Setup cancelled.
    pause
    exit /b 0
)

echo.
echo [1/5] Initializing Git repository...
call init-git.bat
if errorlevel 1 (
    echo ❌ Git initialization failed
    pause
    exit /b 1
)

echo.
echo [2/5] Repository Information
echo ========================================
echo Repository Name: licenseflow
echo Description: Professional software licensing platform with automated license generation, secure activation, and payment processing
echo.
echo Topics to add on GitHub:
echo - software-licensing
echo - fastapi
echo - react
echo - stripe
echo - docker
echo - license-management
echo - e-commerce
echo - api
echo.

echo [3/5] Create GitHub Repository
echo ========================================
echo Please follow these steps:
echo.
echo 1. Go to: https://github.com/new
echo 2. Repository name: licenseflow
echo 3. Description: Professional software licensing platform with automated license generation, secure activation, and payment processing
echo 4. Make it Public
echo 5. DO NOT initialize with README, .gitignore, or license (we already have them)
echo 6. Click "Create repository"
echo.

set /p GITHUB_USERNAME="Enter your GitHub username: "
if "%GITHUB_USERNAME%"=="" (
    echo ❌ GitHub username is required
    pause
    exit /b 1
)

echo.
echo [4/5] Pushing to GitHub...
call push-to-github.bat
if errorlevel 1 (
    echo ❌ Failed to push to GitHub
    pause
    exit /b 1
)

echo.
echo [5/5] Final Setup Steps
echo ========================================
echo Please complete these steps on GitHub:
echo.
echo 1. Add repository topics:
echo    - Go to: https://github.com/%GITHUB_USERNAME%/licenseflow
echo    - Click the gear icon next to "About"
echo    - Add topics: software-licensing, fastapi, react, stripe, docker, license-management
echo.
echo 2. Set up branch protection:
echo    - Go to: Settings ^> Branches
echo    - Add rule for 'main' branch
echo    - Require pull request reviews
echo    - Require status checks to pass
echo.
echo 3. Enable GitHub Actions:
echo    - Go to: Actions tab
echo    - Enable workflows
echo.
echo 4. Create your first release:
echo    - Go to: Releases ^> Create a new release
echo    - Tag: v1.0.0
echo    - Title: Initial Release
echo    - Description: First release of LicenseFlow
echo.

echo ========================================
echo    🎉 GitHub Setup Complete!
echo ========================================
echo.
echo Your professional repository is now live at:
echo https://github.com/%GITHUB_USERNAME%/licenseflow
echo.
echo Features included:
echo ✅ Professional README with badges
echo ✅ Issue and PR templates
echo ✅ GitHub Actions CI/CD
echo ✅ MIT License
echo ✅ Contributing guidelines
echo ✅ Comprehensive documentation
echo ✅ Docker support
echo ✅ Setup scripts
echo.
echo Next steps:
echo 1. Complete the final setup steps above
echo 2. Share your repository
echo 3. Start accepting contributions
echo 4. Create releases
echo.
echo Press any key to exit...
pause >nul
