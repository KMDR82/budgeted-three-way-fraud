#!/usr/bin/env bash
# R1 setup on WSL2: environment, folders, data. Run once:  bash setup.sh
set -euo pipefail
BASE="$HOME/projects/fraud_r1"
BACKUP="${FRAUD_BACKUP_DIR:-}"        # optional backup folder (e.g. a mounted cloud drive)

# 1) conda environment + Jupyter kernel
conda env create -f environment.yml || conda env update -f environment.yml
eval "$(conda shell.bash hook)"; conda activate fraud_r1
python -m ipykernel install --user --name fraud_r1 --display-name "Python (fraud_r1)"

# 2) folders
mkdir -p "$BASE"/{dataset,fig,output,model,notebook,logs}
if [ -n "$BACKUP" ]; then [ -d "$BACKUP" ] || mkdir "$BACKUP" || echo "WARNING: backup folder could not be created: $BACKUP"; fi

# 3) data (needs ~/.kaggle/kaggle.json from your Kaggle account; IEEE-CIS competition rules already accepted)
cd "$BASE/dataset"
[ -f train_transaction.csv ] || { kaggle competitions download -c ieee-fraud-detection -f train_transaction.csv; \
                                  kaggle competitions download -c ieee-fraud-detection -f train_identity.csv; \
                                  for z in *.zip; do unzip -o "$z" && rm "$z"; done; }
[ -f creditcard.csv ] || { kaggle datasets download -d mlg-ulb/creditcardfraud && unzip -o creditcardfraud.zip && rm creditcardfraud.zip; }
[ -f bs140513_032310.csv ] || wget -q -O bs140513_032310.csv \
  "https://raw.githubusercontent.com/atavci/fraud-detection-on-banksim-data/master/Data/synthetic-data-from-a-financial-payment-system/bs140513_032310.csv"
ls -la "$BASE/dataset"

# 4) record the exact software versions (for the reproducibility appendix, R3.14)
pip freeze > "$BASE/logs/pip_freeze.txt"; nvidia-smi > "$BASE/logs/nvidia_smi.txt"
echo "Setup done: $BASE"
