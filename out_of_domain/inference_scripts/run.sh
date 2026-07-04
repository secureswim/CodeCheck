#!/usr/bin/env bash
set -e
cd "$(dirname "$0")"

# 1. Install dependencies
pip install -r requirements.txt

# 2. Run inference
#    NOTE: baselines/catboost.py and baselines/svm.py require model
#    artifacts (catboost_unified.cbm / svm_unified.joblib) produced by
#    training modules (catboost_unified.py / svm_unified.py) that are not
#    present in this repository. Set MODEL_DIR accordingly, or see the
#    top-level README for details, before running these two.
python baselines/catboost.py
python baselines/svm.py

# 3. Run DNN inference
python dnns.py
