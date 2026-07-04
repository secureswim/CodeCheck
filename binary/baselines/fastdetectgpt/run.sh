#!/usr/bin/env bash
set -e
cd "$(dirname "$0")"

# 1. Install dependencies
pip install -r requirements.txt

# 2. Clone the Fast-DetectGPT repo (provides model.py / fast_detect_gpt.py)
if [ ! -d "fast-detect-gpt" ]; then
  git clone https://github.com/baoguangsheng/fast-detect-gpt.git
fi

# 3. Run the baseline
#    NOTE: this script processes ONE chunk (CHUNK_INDEX, hardcoded at the top
#    of fastdetect_baseline.py) out of TOTAL_CHUNKS, then immediately tries to
#    merge+score all chunk result CSVs together. To reproduce the original
#    workflow, edit CHUNK_INDEX and re-run once per chunk before the final
#    merge step will find every file it expects.
python fastdetect_baseline.py
