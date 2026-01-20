# 🐍 Python Flask + Bazel Example Project

[![Review](https://img.shields.io/badge/Status-Perfect-brightgreen)](#)
[![Python](https://img.shields.io/badge/Python-3.11-blue)](#)
[![Build](https://img.shields.io/badge/Build-Bazel-orange)](#)

A professional-grade example of a Python Flask application integrated with the **Bazel** build system, supporting modern developer workflows and production-ready packaging.

---

## 🚀 Quick Start

Initialize your environment and verify the project in one command:
```bash
./setup.sh
```

## 🏗️ Project Architecture

```text
├── app/               # Main application source code
│   ├── main.py        # Flask server logic
│   └── BUILD          # Bazel targets (binary, package, wheel)
├── test/              # Test suite
│   ├── conftest.py    # Pytest fixtures
│   ├── main_test.py   # Functional tests
│   └── BUILD          # Bazel test targets
├── MODULE.bazel       # Bzlmod dependency definitions
├── pyproject.toml     # Python packaging standard
└── ruff.toml          # Linting & Formatting rules
```

## 🛠️ Developer Workflow

### Testing
| Tool | Command | Best For |
| :--- | :--- | :--- |
| **Bazel** | `bazel test //...` | CI/CD & Reproducibility |
| **Pytest** | `pytest` | Rapid local iterations |

### Linting & Formatting
We use **Ruff** for high-speed code quality checks:
```bash
ruff check .      # Check for errors
ruff format .     # Auto-format code
```

## 📦 Distribution
Build a production-ready `.whl` package using Bazel:
```bash
./build.sh
```
The artifact will be generated in `dist/python_project-0.1.0-py3-none-any.whl`.

---
*Created with ❤️ for premium Python development.*
