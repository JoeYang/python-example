#!/bin/bash

# Exit on error
set -e

echo "Initializing project..."

# 1. Setup Virtual Environment
if [ ! -d ".venv" ]; then
    echo "Creating virtual environment..."
    python3 -m venv .venv
else
    echo "Virtual environment already exists."
fi

# 2. Activate and install dependencies
echo "Installing dependencies..."
source .venv/bin/activate
pip install --upgrade pip
pip install -r requirements.txt
pip install -e .

# 2.1 Install Git Hooks
if [ -d ".git" ]; then
    echo "Installing Git hooks..."
    cp scripts/pre-commit-hook.sh .git/hooks/pre-commit
    chmod +x .git/hooks/pre-commit
fi

# 3. Bazel Build & Test
echo "Building with Bazel..."
bazel build //...

echo "Running tests with Bazel..."
bazel test //...

# 4. Linting
echo "Running Linter (Ruff)..."
ruff check .

echo "Setup complete! You can now start the server with: bazel run //app:main"
