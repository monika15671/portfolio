@echo off
echo Setting up Git repository and pushing to GitHub...
echo.

REM Check if Git is installed
git --version >nul 2>&1
if errorlevel 1 (
    echo Git is not installed or not in PATH.
    echo Please install Git first from https://git-scm.com/download/win
    echo Then restart this script.
    pause
    exit /b 1
)

REM Navigate to project directory
cd /d "C:\Users\USER\Downloads\monika_portfolio"

REM Initialize git repository
echo Initializing Git repository...
git init

REM Add all files
echo Adding files to repository...
git add .

REM Create initial commit
echo Creating initial commit...
git commit -m "Initial portfolio commit - Monika's portfolio website"

REM Add remote repository
echo Adding remote repository...
git remote add origin https://github.com/monika15671/portfolio.git

REM Create and switch to main branch
echo Setting up main branch...
git branch -M main

REM Push to GitHub
echo Pushing to GitHub...
git push -u origin main

echo.
echo Repository successfully pushed to GitHub!
echo Visit: https://github.com/monika15671/portfolio
pause
