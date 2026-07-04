# CoDET-M4 Code-Authorship / AI-Text Detection

Experiments for detecting AI-generated code and identifying which model
generated it, across three tasks:

- **`binary/`** — human vs. AI-generated code (binary classification).
- **`authorship_identification/`** — given AI-generated code, which model
  generated it (multi-class classification).
- **`out_of_domain/`** — generalization checks: unseen programming
  languages, unseen data domains, plus the inference scripts used to
  evaluate trained models on those out-of-domain sets.

`NLP_Project_Report.pdf` is the write-up for the project.

## Layout

Each leaf folder below is a self-contained experiment: a script, its
`requirements.txt`, and a `run.sh` that installs dependencies and runs it.

```
binary/
  baselines/catboost/      CatBoost baseline
  baselines/svm/           Linear SVM (Nystroem RBF) baseline
  baselines/fastdetectgpt/ Fast-DetectGPT baseline (zero-shot, needs an external clone - see below)
  dnns/                    RoBERTa / T5-encoder / CodeT5 classifiers

authorship_identification/
  baselines/catboost/      CatBoost baseline
  baselines/svm/           Linear SVM (Nystroem RBF) baseline
  dnn/                     CodeT5-based classifier + a second proposed model

out_of_domain/
  dataset/unseen_domains/    Generates the unseen-domain dataset (vLLM-based)
  dataset/unseen_languages/  Generates the unseen-language dataset (LeetCode + CodeSearchNet)
  inference_scripts/         Runs trained baselines/DNNs against the OOD sets
```

## Running an experiment

From inside any leaf folder:

```bash
bash run.sh
```

Each `run.sh` installs that folder's `requirements.txt` and then runs the
script(s). GPU is recommended for anything under `dnns/` or `dnn/`, and
required for `out_of_domain/dataset/unseen_domains/` (vLLM).

## Notes on script provenance

Most scripts here were exported from Google Colab notebooks. They've been
cleaned up so they run as plain `python script.py`:

- Invalid Colab magic commands (`!pip install ...`, `!git clone ...`) were
  removed from the `.py` files; the same installs now live in each folder's
  `requirements.txt`, and any one-off `git clone` steps live in `run.sh`.
- `google.colab`/Google Drive mounting is wrapped in `try/except` and falls
  back to a local output directory when not running in Colab (several
  scripts already did this; a few were fixed to match).
- A couple of hardcoded `/content/...` paths (Colab's local disk) were
  replaced with environment-variable overrides that default to a local,
  relative path - e.g. `DRIVE_ROOT` in
  `out_of_domain/dataset/unseen_domains/dataset.py` and
  `GDRIVE_OUTPUT_DIR` in `out_of_domain/dataset/unseen_languages/dataset.py`.

No model/training logic was changed - these were execution-environment
fixes only.

## Known gaps

- `out_of_domain/inference_scripts/baselines/catboost.py` and `svm.py`
  import `catboost_unified` and `svm_unified` respectively - the training
  modules that would have produced the model artifacts (`catboost_unified.cbm`,
  `svm_unified.joblib`) these scripts load via `MODEL_DIR`. Those training
  modules aren't present in this repository. If you have them, drop them
  next to these inference scripts (or on `PYTHONPATH`) and set `MODEL_DIR`.
- `binary/baselines/fastdetectgpt/fastdetect_baseline.py` expects the
  [fast-detect-gpt](https://github.com/baoguangsheng/fast-detect-gpt) repo
  cloned alongside it (`run.sh` does this automatically). It also processes
  data in numbered chunks (`CHUNK_INDEX`/`TOTAL_CHUNKS`, edited by hand) and
  then tries to merge all chunk result files together in the same run -
  this mirrors the original Colab workflow of running each chunk
  separately before merging.
