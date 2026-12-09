# Data

The datasets are not redistributed in this repository, and no file in it contains their features or labels. Obtain them from their providers and accept their terms of use.

| Dataset | Source | Files used | Notes |
|---|---|---|---|
| IEEE-CIS Fraud Detection | Kaggle competition `ieee-fraud-detection` (https://www.kaggle.com/competitions/ieee-fraud-detection) | `train_transaction.csv`, `train_identity.csv` | Accept the competition rules on Kaggle first. The unlabelled test files are not used. |
| ULB credit card fraud | Kaggle dataset `mlg-ulb/creditcardfraud` | `creditcard.csv` | |
| BankSim | Public CSV `bs140513_032310.csv` | `bs140513_032310.csv` | Downloaded by `environment/setup.sh` from the URL given there. |

`environment/setup.sh` downloads all three files into `~/projects/fraud_r1/dataset/` with the Kaggle API. The Kaggle API needs your own token in `~/.kaggle/kaggle.json` (permissions 600); never place this file in the repository.
