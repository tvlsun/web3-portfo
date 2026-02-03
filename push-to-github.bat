@echo off
echo ========================================
echo Pushing Web3 Portfolio to GitHub
echo ========================================
echo.

REM Check if git is installed
git --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ERROR: Git is not installed!
    echo.
    echo Please install Git first:
    echo 1. Download from: https://git-scm.com/download/win
    echo 2. Install with default settings
    echo 3. Restart this script
    echo.
    pause
    exit /b 1
)

echo Git detected! Proceeding with setup...
echo.

REM Initialize Git repository if not already initialized
if not exist ".git" (
    echo Initializing Git repository...
    git init
    echo.
)

REM Configure Git user (change these if needed)
git config user.name "tvlsun"
git config user.email "tvlsun@users.noreply.github.com"

REM Add all files
echo Adding all files...
git add .
echo.

REM Commit changes
echo Committing changes...
git commit -m "Initial commit: Web3 Gamer Portfolio with anichess.com promotion"
echo.

REM Add remote repository
echo Adding GitHub remote...
git remote remove origin 2>nul
git remote add origin https://github.com/tvlsun/web3-portfo.git
echo.

REM Set branch to main
echo Setting branch to main...
git branch -M main
echo.

REM Push to GitHub
echo Pushing to GitHub...
echo You may be prompted for GitHub credentials.
echo.
git push -u origin main --force

echo.
echo ========================================
echo Done!
echo ========================================
echo.
echo Your website is now on GitHub!
echo Visit: https://github.com/tvlsun/web3-portfo
echo.
echo To enable GitHub Pages:
echo 1. Go to repository Settings
echo 2. Click "Pages" in sidebar
echo 3. Source: "Deploy from a branch"
echo 4. Branch: "main" / root
echo 5. Save
echo.
echo Your site will be live at:
echo https://tvlsun.github.io/web3-portfo
echo.
pause
