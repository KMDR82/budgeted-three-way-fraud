#!/usr/bin/env bash
# Copy outputs, figures, notebook and logs to a backup folder (datasets and model files are not copied).
# Usage: FRAUD_BACKUP_DIR=/path/to/backup bash backup.sh
set -euo pipefail
: "${FRAUD_BACKUP_DIR:?set FRAUD_BACKUP_DIR to the backup folder}"
rsync -r --inplace --checksum --no-perms --no-owner --no-group --info=stats1 "$HOME/projects/fraud_r1/"{output,fig,notebook,logs} "$FRAUD_BACKUP_DIR/"
