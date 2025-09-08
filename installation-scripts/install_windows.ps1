# PowerShell script for installing Git Worktree TUI on Windows
# Run this script as Administrator

Write-Host "===== Git Worktree TUI - Windows Installation =====" -ForegroundColor Green
Write-Host "This script will install all necessary dependencies and set up the application." -ForegroundColor Green

# Check if Git is installed
if (!(Get-Command git -ErrorAction SilentlyContinue)) {
    Write-Host "Git is not installed. Please install Git from https://git-scm.com/download/win" -ForegroundColor Red
    Write-Host "After installing Git, run this script again." -ForegroundColor Red
    exit 1
}
else {
    Write-Host "Git is already installed." -ForegroundColor Green
}

# Install pyenv-win
if (!(Test-Path -Path "$env:USERPROFILE\.pyenv")) {
    Write-Host "Installing pyenv-win..." -ForegroundColor Yellow
    Invoke-WebRequest -UseBasicParsing -Uri "https://raw.githubusercontent.com/pyenv-win/pyenv-win/master/pyenv-win/install-pyenv-win.ps1" -OutFile "./install-pyenv-win.ps1"
    & "./install-pyenv-win.ps1"
    
    # Set environment variables
    [System.Environment]::SetEnvironmentVariable('PYENV', $env:USERPROFILE + '\.pyenv\pyenv-win\', 'User')
    [System.Environment]::SetEnvironmentVariable('PYENV_HOME', $env:USERPROFILE + '\.pyenv\pyenv-win\', 'User')
    [System.Environment]::SetEnvironmentVariable('path', $env:USERPROFILE + '\.pyenv\pyenv-win\bin;' + $env:USERPROFILE + '\.pyenv\pyenv-win\shims;' + $env:Path, 'User')
    
    # Update current session PATH
    $env:PYENV = "$env:USERPROFILE\.pyenv\pyenv-win\"
    $env:PYENV_HOME = "$env:USERPROFILE\.pyenv\pyenv-win\"
    $env:Path = "$env:USERPROFILE\.pyenv\pyenv-win\bin;$env:USERPROFILE\.pyenv\pyenv-win\shims;$env:Path"
    
    Write-Host "pyenv-win installed and configured." -ForegroundColor Green
}
else {
    Write-Host "pyenv-win already installed." -ForegroundColor Green
}

# Install uv
if (!(Get-Command uv -ErrorAction SilentlyContinue)) {
    Write-Host "Installing uv..." -ForegroundColor Yellow
    
    # Try to install with pip first
    try {
        pip install uv
        Write-Host "uv installed with pip." -ForegroundColor Green
    }
    catch {
        # If pip fails, download the installer
        Write-Host "Installing uv with installer..." -ForegroundColor Yellow
        Invoke-WebRequest -Uri "https://github.com/astral-sh/uv/releases/latest/download/uv-installer.exe" -OutFile "uv-installer.exe"
        Start-Process -FilePath ".\uv-installer.exe" -Wait
        Remove-Item "uv-installer.exe"
    }
}
else {
    Write-Host "uv already installed." -ForegroundColor Green
}

# Install Python 3.13.0
Write-Host "Installing Python 3.13.0 with pyenv..." -ForegroundColor Yellow
pyenv install 3.13.0
pyenv local 3.13.0

# Set up the project
Write-Host "Setting up the project..." -ForegroundColor Yellow
pyenv local 3.13.0
uv sync

Write-Host "===== Installation Complete =====" -ForegroundColor Green
Write-Host "You can now run the application with: uv run main.py" -ForegroundColor Cyan
Write-Host "To specify a repository path: uv run main.py C:\path\to\your\repository" -ForegroundColor Cyan
Write-Host "Or create a .env file with GIT_REPO_PATH=C:\path\to\your\repository" -ForegroundColor Cyan
