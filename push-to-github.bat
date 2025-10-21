@echo off
echo ========================================
echo    Push LicenseFlow to GitHub
echo ========================================
echo.

set /p GITHUB_USERNAME="Enter your GitHub username: "
if "%GITHUB_USERNAME%"=="" (
    echo ❌ GitHub username is required
    pause
    exit /b 1
)

echo.
echo [1/4] Adding remote origin...
git remote add origin https://github.com/%GITHUB_USERNAME%/licenseflow.git
if errorlevel 1 (
    echo ℹ️ Remote origin already exists, updating...
    git remote set-url origin https://github.com/%GITHUB_USERNAME%/licenseflow.git
)
echo ✅ Remote origin configured

echo.
echo [2/4] Pushing main branch...
git push -u origin main
if errorlevel 1 (
    echo ❌ Failed to push main branch
    echo Please make sure the repository exists on GitHub
    pause
    exit /b 1
)
echo ✅ Main branch pushed

echo.
echo [3/4] Pushing develop branch...
git push -u origin develop
if errorlevel 1 (
    echo ❌ Failed to push develop branch
    pause
    exit /b 1
)
echo ✅ Develop branch pushed

echo.
echo [4/4] Setting up branch protection...
echo ℹ️ Please set up branch protection rules on GitHub:
echo    1. Go to: https://github.com/%GITHUB_USERNAME%/licenseflow/settings/branches
echo    2. Add rule for 'main' branch
echo    3. Require pull request reviews
echo    4. Require status checks to pass
echo    5. Require branches to be up to date

echo.
echo ========================================
echo    Successfully Pushed to GitHub!
echo ========================================
echo ✅ Repository: https://github.com/%GITHUB_USERNAME%/licenseflow
echo ✅ Main branch: https://github.com/%GITHUB_USERNAME%/licenseflow/tree/main
echo ✅ Develop branch: https://github.com/%GITHUB_USERNAME%/licenseflow/tree/develop
echo.
echo ========================================
echo    Repository Features
echo ========================================
echo ✅ Professional README with badges
echo ✅ Issue and PR templates
echo ✅ GitHub Actions CI/CD
echo ✅ MIT License
echo ✅ Contributing guidelines
echo ✅ Comprehensive documentation
echo.
echo ========================================
echo    Next Steps
echo ========================================
echo 1. Add repository topics: software-licensing, fastapi, react, stripe, docker
echo 2. Enable GitHub Pages (optional)
echo 3. Set up branch protection rules
echo 4. Invite collaborators (optional)
echo 5. Create your first release
echo.
echo Press any key to exit...
pause >nul
