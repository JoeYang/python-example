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

# 3. Bazel Build & Test
echo "Building with Bazel..."
bazel build //...

echo "Running tests with Bazel..."
bazel test //...

echo "Setup complete! You can now start the server with: bazel run //app:main"
