# Python Flask Bazel Project

This is a basic Python Flask project managed by Bazel.

## Quick Start

Run the setup script to initialize the virtual environment, install dependencies, and run tests:
```bash
./setup.sh
```

## Structure

- `MODULE.bazel`: Defines external dependencies (`rules_python`, `flask`, etc.).
- `requirements.txt`: Python package dependencies.
- `app/main.py`: The Flask server with a `/ping` endpoint.
- `app/main_test.py`: Unit tests for the Flask server.
- `app/BUILD`: Bazel targets for building and testing.

## Commands

### Build
```bash
bazel build //app:main
```

### Test
```bash
# Using Bazel
bazel test //test:main_test

# Using pytest (locally)
pytest
```

### Run
```bash
bazel run //app:main
```

## Packaging (Wheel)

### Build with Bazel
```bash
bazel build //app:app_wheel
```
The wheel will be located at `bazel-bin/app/python_project-0.1.0-py3-none-any.whl`.

### Build with standard Python
```bash
# Install 'build' package
pip install build
# Build wheel and sdist
python -m build
```
The wheel will be located in the `dist/` directory.

### Local Development (IDE fix)
If your IDE shows `ModuleNotFoundError` or can't find the `app` package, run:
```bash
pip install -e .
```
This installs the project in "editable" mode so the `app` module is available in your environment.
