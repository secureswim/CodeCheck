#!/usr/bin/env bash
# dataset.py — Linux run script
# Requires: Python 3.10+, pip, git on PATH
#           CUDA-capable GPU recommended
set -e
cd "$(dirname "$0")"

echo "============================================================"
echo " OOD Dataset Pipeline — Setup & Run"
echo "============================================================"

# 1. Check Python
if ! command -v python3 >/dev/null 2>&1; then
  echo "[ERROR] Python not found. Install Python 3.10+ and add it to PATH."
  exit 1
fi

# 2. Check Git (needed for repo cloning in Stage 1)
if ! command -v git >/dev/null 2>&1; then
  echo "[ERROR] Git not found. Install Git and add it to PATH."
  exit 1
fi

# 3. Install dependencies
echo
echo "[STEP 1] Installing Python dependencies..."
pip install -r requirements.txt

# 4. Google Drive mirroring is off by default (not available outside Colab).
#    dataset.py reads GDRIVE_OUTPUT_DIR and only mirrors output there if set.
echo
echo "[STEP 2] Local (non-Colab) run - Google Drive mirroring disabled."
unset GDRIVE_OUTPUT_DIR

# 5. Run the pipeline
echo
echo "[STEP 3] Running dataset.py..."
echo "   Output will be saved to: ./ood_dataset/"
echo
python3 dataset.py

echo
echo "============================================================"
echo " Pipeline complete. Results in ./ood_dataset/"
echo "============================================================"
