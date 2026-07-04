#!/usr/bin/env bash
set -e
cd "$(dirname "$0")"

# 1. Install dependencies
pip install -r requirements.txt

# 2. Run training + evaluation
python catboost_authorship.py
