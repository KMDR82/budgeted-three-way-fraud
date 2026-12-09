# Budget-constrained three-way decisions for fraud detection

Code and results for the manuscript *"Budget-constrained three-way decisions for fraud detection: an empirical evaluation with calibrated scores"* by Ahmet Akkaya (Applied Soft Computing, under review, revised version R1).

The study treats the choice between approving a transaction, sending it to an analyst for review and blocking it as a three-way decision whose boundary region (the reviews) is limited by analyst capacity. The budgeted Bayes policy (P7) calibrates the scores of any classifier, accepts or rejects by amount-dependent expected cost and fills the boundary region with the transactions for which a review saves most in expectation. The rule itself is known from the triage literature; the study is an empirical comparison. P7 is compared with six policies from the cost-sensitive, alert, reject-option and threshold-based three-way decision literature (P1–P6) and with four competitors tuned to the same cost model (P1-c, P5-t, P6-t, P6-joint), on three public datasets, four scoring models (XGBoost, LightGBM, CatBoost, FT-Transformer) and five independent training runs per model, with the budget enforced offline, on arrival and per period.

## Repository structure

| Path | Content |
|---|---|
| `notebook/fraud_triage_asc_r1.ipynb` | Complete pipeline of the revised manuscript: raw data → models (five runs) → calibration → decision policies → statistics → every table, figure and number (Steps 1–24) |
| `environment/` | Conda environment, setup script (folders, data download), environment check, backup script and the exact package list of the run (`pip_freeze.txt`) |
| `results/output/` | Result files written by the notebook (CSV/JSON), including `manuscript_numbers.csv`, the registry of every number quoted in the manuscript with its source file, the run-level policy costs and bootstrap results, and the model scores (`pred_*.npz`: predicted probabilities only, no features or labels) |
| `results/output/supp/` | Result files of the additional analyses (supplementary material) |
| `results/tables/` | Manuscript and supplementary tables (LaTeX) |
| `figures/manuscript/` | Manuscript Figures 1–7 and supplementary Figures S1–S2 (PDF, PNG) |
| `figures/notebook/` | Figures as written by the notebook, with the data of each figure (CSV) |
| `tools/figure1_drawio.py` | Generates the editable diagram of Figure 1 (`figures/manuscript/Figure_1.drawio`) |
| `data/README.md` | How to obtain the three datasets (they are not redistributed here) |
| `archive/submitted_version/` | Notebook, results and figures of the originally submitted version (single run on Kaggle), kept for traceability |

## Reproducing the results

The revision was run on a workstation with an NVIDIA RTX 4500 Ada GPU (24 GB), an Intel Core i9-14900K CPU and 128 GB of memory, under Ubuntu on WSL2.

1. Install Miniconda/Anaconda, place your Kaggle API token in `~/.kaggle/kaggle.json` (`chmod 600`) and accept the rules of the IEEE-CIS competition on Kaggle.
2. Run `bash environment/setup.sh`. It creates the conda environment `fraud_r1` (Python 3.11), registers the Jupyter kernel, creates `~/projects/fraud_r1/{dataset,fig,output,model,notebook,logs}` and downloads the data.
3. Optionally check the installation with `python environment/check_env.py`.
4. Copy `notebook/fraud_triage_asc_r1.ipynb` to `~/projects/fraud_r1/notebook/`, open it with the `Python (fraud_r1)` kernel and run the steps in order. Step 1 holds all settings (paths, seeds 42–46, budgets, costs, grids). Steps that train models save their predictions and can be resumed. Step 1 also defines an optional backup of the results; to enable it, set the environment variable `FRAUD_BACKUP_DIR` to an existing folder (for example `export FRAUD_BACKUP_DIR=/path/to/backup`).

XGBoost, CatBoost and the FT-Transformer are trained on the GPU, which is not bit-reproducible; the five runs per model quantify this variation together with that of the seeds.

## Manuscript items and their sources

| Manuscript | Notebook output |
|---|---|
| Table 3 (datasets) | `results/tables/main/table1_datasets.tex` |
| Table 4 (detection) | Step 23 → `table2_detection.tex` |
| Table 5 (policy costs) | Step 23 → `table3_policy_costs.tex` |
| Table 6 (bootstrap verdicts) | Step 23 → `table4_bootstrap.tex` |
| Table 7 (pooled reductions) | Step 23 → `table5_effects.tex` |
| Table 8 (additional analyses) | Step 23 → `table6_robustness.tex` |
| Tables S1–S9 | Step 23 → `results/tables/supplementary/` |
| Figure 1 | `tools/figure1_drawio.py` (schematic, exported from draw.io) |
| Figures 2–7 | Step 24 → `Figure_2` … `Figure_7` |
| Figure S1 (ECE by amount quintile) | Step 24 → notebook file `Figure_S2` |
| Figure S2 (cost grid) | Step 24 → notebook file `Figure_S1` |
| Numbers in the text | `results/output/manuscript_numbers.csv` (key, value, source file) |

Tables 1 and 2 of the manuscript (approaches, notation) are text tables. The headers of some LaTeX tables in `results/tables/` were shortened by hand to fit the page; their numbers are those written by the notebook.

## Citation

If you use this code, please cite the article (reference to be added on publication) and this repository:

```
A. Akkaya, budgeted-three-way-fraud: code and results for budget-constrained three-way decisions in fraud detection, GitHub repository, 2026. https://github.com/KMDR82/budgeted-three-way-fraud
```

## Licence

Code: MIT (see `LICENSE`). The datasets are subject to the terms of their providers and are not included.
