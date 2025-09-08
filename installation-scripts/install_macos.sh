#!/bin/bash
# Installation script for Git Worktree TUI on macOS

set -e  # Exit on error

echo "===== Git Worktree TUI - macOS Installation ====="
echo "This script will install all necessary dependencies and set up the application."

# Check if Homebrew is installed
if ! command -v brew &> /dev/null; then
    echo "Installing Homebrew..."
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
else
    echo "Homebrew already installed. Updating..."
    brew update
fi

# Install pyenv
if ! command -v pyenv &> /dev/null; then
    echo "Installing pyenv..."
    brew install pyenv
    
    # Configure shell for pyenv
    echo 'export PYENV_ROOT="$HOME/.pyenv"' >> ~/.zshrc
    echo 'command -v pyenv >/dev/null || export PATH="$PYENV_ROOT/bin:$PATH"' >> ~/.zshrc
    echo 'eval "$(pyenv init -)"' >> ~/.zshrc
    
    # Apply changes to current shell
    export PYENV_ROOT="$HOME/.pyenv"
    export PATH="$PYENV_ROOT/bin:$PATH"
    eval "$(pyenv init -)"
    
    echo "pyenv installed and configured."
else
    echo "pyenv already installed."
fi

# Install uv
if ! command -v uv &> /dev/null; then
    echo "Installing uv..."
    brew install uv
else
    echo "uv already installed."
fi

# Install Python 3.13.0
echo "Installing Python 3.13.0 with pyenv..."
pyenv install -s 3.13.0
pyenv local 3.13.0

# Set up the project
echo "Setting up the project..."
pyenv local 3.13.0
uv sync

echo "===== Installation Complete ====="
echo "You can now run the application with: uv run main.py"
echo "To specify a repository path: uv run main.py /path/to/your/repository"
echo "Or create a .env file with GIT_REPO_PATH=/path/to/your/repository"
