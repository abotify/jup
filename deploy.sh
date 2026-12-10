#!/bin/bash
set -e

python3 -m venv .venv
source .venv/bin/activate
python -m pip install --upgrade pip
python -m pip install -r requirements-deploy.txt

mkdir -p content
cp -f README.md content/
jupyter lite build --contents content --output-dir dist
