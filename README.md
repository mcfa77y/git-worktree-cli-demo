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

## Installation

### Quick Installation (Recommended)

We provide installation scripts for all major platforms in the `installation-scripts` folder:

```bash
# Clone the repository
git clone https://github.com/mcfa77y/git-worktree-cli-demo
cd git-worktree-cli-demo
```

Then run the appropriate script for your platform:

#### macOS

```bash
chmod +x installation-scripts/install_macos.sh
./installation-scripts/install_macos.sh
```

#### Linux (Ubuntu/Debian)

```bash
chmod +x installation-scripts/install_linux.sh
./installation-scripts/install_linux.sh
```

#### Windows

```powershell
PowerShell -ExecutionPolicy Bypass -File .\installation-scripts\install_windows.ps1
```

## Prerequisites (Manual Installation)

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

### Manual Installation

If you prefer to install dependencies manually, follow these steps:

#### Prerequisites

- Make sure you have [pyenv](#installing-pyenv) installed for your platform
- Make sure you have [uv](#installing-uv) installed for your platform

#### Installation Steps

1. Clone the repository

```bash
git clone https://github.com/mcfa77y/git-worktree-cli-demo
cd git-worktree-cli-demo
```

2. Install Python and dependencies

##### macOS and Linux

```bash
# Install Python version with pyenv
pyenv install 3.13.0
pyenv local 3.13.0

# Install dependencies using uv
uv sync
```

##### Windows

```powershell
# Install Python version with pyenv-win
pyenv install 3.13.0
pyenv local 3.13.0

# Install dependencies using uv
uv sync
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

## Project Origin

This project was created with the help of AI assistance. The initial prompt that sparked the development of this tool was:

> Let's create a beautiful terminal user interface (TUI) for working with git worktrees. The TUI should provide options for:
> - Listing existing worktrees
>   - Order worktrees by creation date (newest first) and show age in days
>   - Use fuzzy search for listing worktrees
> - Removing existing worktrees
>   - Use fuzzy search for removing multiple worktrees
>   - Let's also display the age of the worktree in days.
> - Adding worktrees from remote branches
>   - Use fuzzy search for adding a single worktree
>   - Let's also display the age of the worktree in days.
>
> - Project structure:
>   - We'll be using uv as our package manager and pyenv as our Python version manager. 
>   - We'll use InquirerPy for the interface and pygit2 for Git operations.
>   - Our git repo path will be declared in the .env file. 
> - Let's go step by step and refine this prompt as we go.
> Please ask me any questions you have to help refine this prompt.

The resulting architecture follows a modular design pattern as described in the Architecture section below.

## Architecture

The application follows a modular architecture:

- **Git Repository Manager**: Handles all interactions with pygit2
- **Worktree Manager**: Manages worktree-specific operations
- **TUI Controller**: Manages the InquirerPy interface
- **Application Controller**: Coordinates between the Git and TUI components

## License

MIT
