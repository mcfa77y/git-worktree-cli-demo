# Git Worktree TUI

A beautiful terminal user interface (TUI) for managing Git worktrees using InquirerPy and pygit2.

## Why Use Git Worktrees?

Git worktrees provide several advantages over the traditional approach of stashing changes and switching branches:

1. **Work on multiple branches simultaneously**: With worktrees, you can have multiple branches checked out in different directories at the same time, allowing you to work on different features without stashing or committing incomplete work.

2. **Eliminate context switching overhead**: No need to stash/unstash changes when switching between tasks. Each worktree maintains its own working state.

3. **Improved workflow for code reviews**: You can have the main branch checked out in one worktree while reviewing a pull request in another, making it easy to compare changes.

4. **Build and test different branches in parallel**: Run tests or builds on different branches simultaneously without interference.

5. **Avoid accidental work on the wrong branch**: Each worktree is in a separate directory, making it clear which branch you're working on.

## Features

- List existing worktrees with their paths and branches
- Add new worktrees from local or remote branches
- Remove existing worktrees
- Fetch updates from remote repositories

## Prerequisites

### Installing pyenv

[pyenv](https://github.com/pyenv/pyenv) is a Python version manager that allows you to easily switch between multiple versions of Python.

#### macOS

```bash
# Using Homebrew
brew update
brew install pyenv

# Add to your shell (for bash)
echo 'export PYENV_ROOT="$HOME/.pyenv"' >> ~/.bashrc
echo 'command -v pyenv >/dev/null || export PATH="$PYENV_ROOT/bin:$PATH"' >> ~/.bashrc
echo 'eval "$(pyenv init -)"' >> ~/.bashrc

# For zsh, use ~/.zshrc instead of ~/.bashrc
```

#### Linux (Ubuntu)

```bash
# Install dependencies
sudo apt update
sudo apt install -y make build-essential libssl-dev zlib1g-dev \
libbz2-dev libreadline-dev libsqlite3-dev wget curl llvm \
libncursesw5-dev xz-utils tk-dev libxml2-dev libxmlsec1-dev libffi-dev liblzma-dev

# Install pyenv
curl https://pyenv.run | bash

# Add to your shell
echo 'export PYENV_ROOT="$HOME/.pyenv"' >> ~/.bashrc
echo 'command -v pyenv >/dev/null || export PATH="$PYENV_ROOT/bin:$PATH"' >> ~/.bashrc
echo 'eval "$(pyenv init -)"' >> ~/.bashrc

# Reload shell configuration
source ~/.bashrc
```

#### Windows

For Windows, use [pyenv-win](https://github.com/pyenv-win/pyenv-win):

```powershell
# Using PowerShell (run as Administrator)
Invoke-WebRequest -UseBasicParsing -Uri "https://raw.githubusercontent.com/pyenv-win/pyenv-win/master/pyenv-win/install-pyenv-win.ps1" -OutFile "./install-pyenv-win.ps1"; &"./install-pyenv-win.ps1"

# Add to system environment variables
[System.Environment]::SetEnvironmentVariable('PYENV', $env:USERPROFILE + '\.pyenv\pyenv-win\', 'User')
[System.Environment]::SetEnvironmentVariable('PYENV_HOME', $env:USERPROFILE + '\.pyenv\pyenv-win\', 'User')
[System.Environment]::SetEnvironmentVariable('path', $env:USERPROFILE + '\.pyenv\pyenv-win\bin;' + $env:USERPROFILE + '\.pyenv\pyenv-win\shims;' + $env:Path, 'User')

# Restart your PowerShell or command prompt
```

### Installing uv

[uv](https://github.com/astral-sh/uv) is a fast Python package installer and resolver.

#### macOS

```bash
# Install with pip
pip install uv

# Or using Homebrew
brew install uv
```

#### Linux (Ubuntu)

```bash
# Install with pip
pip install uv

# Or using curl (for the latest version)
curl -LsSf https://astral.sh/uv/install.sh | sh

# Add to your PATH if using the curl method
export PATH="$HOME/.cargo/bin:$PATH"
```

#### Windows

```powershell
# Install with pip
pip install uv

# Or using the Windows installer
Invoke-WebRequest -Uri "https://github.com/astral-sh/uv/releases/latest/download/uv-installer.exe" -OutFile "uv-installer.exe"
.\uv-installer.exe
```

### Installing Windsurf

[Windsurf](https://windsurf.com/) is a code editor for with AI-powered features.

#### macOS, Linux (Ubuntu), and Windows

Windsurf can be installed on all platforms using the [Windsurf](https://windsurf.com/) website. 


## Installation

### Automated Installation

We provide installation scripts for all major platforms in the `installation-scripts` folder:

#### macOS

```bash
# Clone the repository
git clone https://github.com/mcfa77y/git-worktree-cli-demo
cd git-worktree-cli-demo

# Run the installation script
chmod +x installation-scripts/install_macos.sh
./installation-scripts/install_macos.sh
```

#### Linux (Ubuntu/Debian)

```bash
# Clone the repository
git clone https://github.com/mcfa77y/git-worktree-cli-demo
cd git-worktree-cli-demo

# Run the installation script
chmod +x installation-scripts/install_linux.sh
./installation-scripts/install_linux.sh
```

#### Windows

```powershell
# Clone the repository
git clone https://github.com/mcfa77y/git-worktree-cli-demo
cd git-worktree-cli-demo

# Run the installation script (as Administrator)
PowerShell -ExecutionPolicy Bypass -File .\installation-scripts\install_windows.ps1
```

### Manual Installation

#### macOS

```bash
# Clone the repository
git clone https://github.com/mcfa77y/git-worktree-cli-demo
cd git-worktree-cli-demo

# Install Python version (if using pyenv)
pyenv install 3.13.0
pyenv local 3.13.0

# Install dependencies using uv
uv sync

# Or if you prefer pip
# pip install -e .
```

#### Linux (Ubuntu)

```bash
# Clone the repository
git clone https://github.com/mcfa77y/git-worktree-cli-demo
cd git-worktree-cli-demo

# Install Python version (if using pyenv)
pyenv install 3.13.0
pyenv local 3.13.0

# Install dependencies using uv
uv sync

# Or if you prefer pip
# pip install -e .
```

#### Windows

```powershell
# Clone the repository
git clone https://github.com/mcfa77y/git-worktree-cli-demo
cd git-worktree-cli-demo

# Install Python version (if using pyenv-win)
pyenv install 3.13.0
pyenv local 3.13.0

# Install dependencies using uv
uv sync

# Or if you prefer pip
# pip install -e .
```

## Usage

### macOS

```bash
# Run from the repository root
uv run main.py

# Specify a different repository path
uv run main.py /path/to/your/repository
```

### Linux (Ubuntu)

```bash
# Run from the repository root
uv run main.py

# Specify a different repository path
uv run main.py /path/to/your/repository
```

### Windows

```powershell
# Run from the repository root
uv run main.py

# Specify a different repository path
uv run main.py C:\path\to\your\repository
```

### Configuration with .env

You can set a default repository path using a `.env` file:

#### macOS and Linux

```
# .env file
GIT_REPO_PATH=/path/to/your/repository
```

#### Windows

```
# .env file
GIT_REPO_PATH=C:\path\to\your\repository
```

The application will look for repository paths in the following order:
1. Command line argument
2. GIT_REPO_PATH environment variable from .env file
3. Current working directory

## Requirements

- Python 3.13+
- pygit2 1.18.2+
- InquirerPy 0.3.4+
- colorlog 6.9.0+

## Architecture

The application follows a modular architecture:

- **Git Repository Manager**: Handles all interactions with pygit2
- **Worktree Manager**: Manages worktree-specific operations
- **TUI Controller**: Manages the InquirerPy interface
- **Application Controller**: Coordinates between the Git and TUI components

## License

MIT
