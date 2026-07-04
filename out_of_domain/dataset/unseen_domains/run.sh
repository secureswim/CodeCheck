#!/usr/bin/env bash
set -e
cd "$(dirname "$0")"

echo "========== STARTING PROJECT =========="

# 1. Create virtual environment
echo "[1] Setting up virtual environment..."
python3 -m venv venv
source venv/bin/activate

# 2. Upgrade pip
echo "[2] Upgrading pip..."
python -m pip install --upgrade pip

# 3. Install dependencies
#    NOTE: vLLM pulls in its own pinned torch/transformers. Install it first,
#    then the rest of requirements.txt (see the comment at the top of that
#    file).
echo "[3] Installing dependencies..."
pip install vllm
pip install -r requirements.txt

# 4. Run dataset generation pipeline
#    Writes to ./llm_detection_pipeline by default. Set DRIVE_ROOT to
#    checkpoint elsewhere (e.g. a mounted Google Drive path in Colab).
echo "[4] Running dataset generation..."
python dataset.py

# 5. Run the MBPP extension step
#    Reads/writes local CSVs by default. Override with EXTENSION_INPUT_CSV /
#    EXTENSION_OUTPUT_CSV env vars if needed.
echo "[5] Running extension pipeline..."
python extension.py

echo "========== DONE =========="
