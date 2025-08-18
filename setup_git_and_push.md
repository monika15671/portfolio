# Setting up Git and Pushing Portfolio to GitHub

## Step 1: Install Git
Since Git is not currently installed on your system, please follow these steps:

### Option A: Manual Installation
1. Download Git from: https://git-scm.com/download/win
2. Run the installer and follow the default settings
3. Restart your terminal/command prompt after installation

### Option B: Using Chocolatey (if available)
```powershell
choco install git -y
```

### Option C: Using Scoop (if available)
```powershell
scoop install git
```

## Step 2: Verify Git Installation
After installation, open a new terminal and run:
```bash
git --version
```

## Step 3: Initialize Repository and Push to GitHub
Once Git is installed, navigate to your project directory and run these commands:

```bash
# Navigate to your project directory
cd C:\Users\USER\Downloads\monika_portfolio

# Initialize git repository
git init

# Add all files to staging
git add .

# Create initial commit
git commit -m "Initial portfolio commit"

# Add remote repository
git remote add origin https://github.com/monika15671/portfolio.git

# Push to main branch
git branch -M main
git push -u origin main
```

## Step 4: Alternative - Using GitHub Desktop
If you prefer a GUI approach:
1. Download GitHub Desktop from: https://desktop.github.com/
2. Clone your repository
3. Add your project files
4. Commit and push

## Step 5: Troubleshooting
If you encounter authentication issues:
1. Use GitHub CLI: `gh auth login`
2. Or use HTTPS with personal access token
3. Or set up SSH keys

## Current Project Structure
Your portfolio contains:
- HTML files in monika_portfolio/pages/
- CSS files in monika_portfolio/css/
- Configuration files (package.json, tailwind.config.js)
- Public assets in monika_portfolio/public/
