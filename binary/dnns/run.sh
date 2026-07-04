#!/usr/bin/env bash
set -e
cd "$(dirname "$0")"

# 1. Install dependencies
pip install -r requirements.txt

# 2. Run the RoBERTa/T5-encoder binary classifiers
python dnn_binary.py

# 3. Run the CodeT5 binary classifier
python codet5_binary.py
