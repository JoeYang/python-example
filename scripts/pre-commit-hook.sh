#!/bin/bash

# Ensure we are in the virtual environment or point to it
RUFF=".venv/bin/ruff"

if [ ! -f "$RUFF" ]; then
    echo "⚠️ Ruff not found in .venv. Skipping lint check."
    exit 0
fi

echo "🔍 Running Ruff linting check..."

# Run ruff check
# We use --force-exclude to respect ignore settings in ruff.toml
$RUFF check .

# Capture the exit code
RESULT=$?

if [ $RESULT -ne 0 ]; then
    echo "❌ Linting errors found. Commit aborted."
    echo "💡 Run '.venv/bin/ruff check . --fix' to solve most issues automatically."
    exit 1
fi

echo "✅ All checks passed!"
exit 0
