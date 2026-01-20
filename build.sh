#!/bin/bash

# Exit on error
set -e

echo "Building distribution package..."

# 1. Clean previous builds
rm -rf dist/
mkdir -p dist/

# 2. Build the wheel with Bazel
echo "Building wheel with Bazel..."
bazel build //app:app_wheel

# 3. Copy the artifact to dist/
WHEEL_PATH=$(bazel cquery //app:app_wheel --output files)
cp $WHEEL_PATH dist/

echo "Build complete!"
echo "The wheel package is available in the dist/ directory:"
ls -l dist/
