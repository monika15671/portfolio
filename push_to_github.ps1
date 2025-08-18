# PowerShell script to push portfolio to GitHub

Write-Host "Setting up Git repository and pushing to GitHub..." -ForegroundColor Green

# Check if Git is installed
try {
    $gitVersion = git --version
    Write-Host "Git is installed: $gitVersion" -ForegroundColor Green
} catch {
    Write-Host "Git is not installed or not in PATH." -ForegroundColor Red
    Write-Host "Please install Git from https://git-scm.com/download/win" -ForegroundColor Yellow
    Write-Host "Then restart this script." -ForegroundColor Yellow
    Read-Host "Press Enter to exit"
    exit 1
}

# Navigate to project directory
Set-Location "C:\Users\USER\Downloads\monika_portfolio"

# Initialize git repository
Write-Host "Initializing Git repository..." -ForegroundColor Cyan
git init

# Add all files
Write-Host "Adding files to repository..." -ForegroundColor Cyan
git add .

# Create initial commit
Write-Host "Creating initial commit..." -ForegroundColor Cyan
git commit -m "Initial portfolio commit - Monika's portfolio website"

# Add remote repository
Write-Host "Adding remote repository..." -ForegroundColor Cyan
git remote add origin https://github.com/monika15671/portfolio.git

# Create and switch to main branch
Write-Host "Setting up main branch..." -ForegroundColor Cyan
git branch -M main

# Push to GitHub
Write-Host "Pushing to GitHub..." -ForegroundColor Cyan
try {
    git push -u origin main
    Write-Host "Repository successfully pushed to GitHub!" -ForegroundColor Green
    Write-Host "Visit: https://github.com/monika15671/portfolio" -ForegroundColor Green
} catch {
    Write-Host "Push failed. This might be due to authentication." -ForegroundColor Red
    Write-Host "Please check your GitHub credentials and try again." -ForegroundColor Yellow
}

Read-Host "Press Enter to exit"
