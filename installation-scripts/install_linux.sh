#!/bin/bash
# Installation script for Git Worktree TUI on Linux (Ubuntu/Debian)

set -e  # Exit on error

echo "===== Git Worktree TUI - Linux Installation ====="
echo "This script will install all necessary dependencies and set up the application."

# Install dependencies
echo "Installing dependencies..."
sudo apt update
sudo apt install -y make build-essential libssl-dev zlib1g-dev \
libbz2-dev libreadline-dev libsqlite3-dev wget curl llvm \
libncursesw5-dev xz-utils tk-dev libxml2-dev libxmlsec1-dev libffi-dev liblzma-dev git

# Install pyenv
if ! command -v pyenv &> /dev/null; then
    echo "Installing pyenv..."
    curl https://pyenv.run | bash
    
    # Configure shell for pyenv
    echo 'export PYENV_ROOT="$HOME/.pyenv"' >> ~/.bashrc
    echo 'command -v pyenv >/dev/null || export PATH="$PYENV_ROOT/bin:$PATH"' >> ~/.bashrc
    echo 'eval "$(pyenv init -)"' >> ~/.bashrc
    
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
    curl -LsSf https://astral.sh/uv/install.sh | sh
    
    # Add to PATH
    export PATH="$HOME/.cargo/bin:$PATH"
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
