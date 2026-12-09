#!/usr/bin/env bash
# Copy outputs, figures, notebook and logs to Google Drive (datasets and model files are not copied)
rsync -r --inplace --checksum --no-perms --no-owner --no-group --info=stats1 "$HOME/projects/fraud_r1/"{output,fig,notebook,logs} "/mnt/g/Drive'ım/fraud_r1_backup/"
