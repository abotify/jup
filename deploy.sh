#!/bin/bash
set -e

# Install uv (fast Python & venv manager that downloads its own standalone Python)
curl -LsSf https://astral.sh | sh
export PATH="$HOME/.local/bin:$PATH"

# Create an isolated Python 3.11 environment and install dependencies
uv venv .venv --python 3.11
source .venv/bin/activate
uv pip install -r requirements-deploy.txt

# Prepare content and build JupyterLite
mkdir -p content
cp -f README.md content/
jupyter lite build --contents content --output-dir dist
