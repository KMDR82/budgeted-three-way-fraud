"""R1 environment check: prints versions and whether each library sees the GPU."""
import platform, numpy, pandas, scipy, sklearn, xgboost, lightgbm, catboost, tensorflow as tf
print("python", platform.python_version())
for m in (numpy, pandas, scipy, sklearn, xgboost, lightgbm, catboost, tf):
    print(f"{m.__name__:12s} {m.__version__}")
print("TF GPUs:", tf.config.list_physical_devices("GPU"))
import numpy as np
X = np.random.rand(2000, 20); y = (X[:, 0] > 0.5).astype(int)
xgboost.XGBClassifier(n_estimators=10, device="cuda").fit(X, y); print("XGBoost GPU: ok")
catboost.CatBoostClassifier(iterations=10, task_type="GPU", verbose=0).fit(X, y); print("CatBoost GPU: ok")
lightgbm.LGBMClassifier(n_estimators=10, verbose=-1).fit(X, y); print("LightGBM CPU: ok")
