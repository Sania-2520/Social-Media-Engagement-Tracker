import json

import joblib
import pandas as pd
from sklearn.compose import ColumnTransformer
from sklearn.ensemble import RandomForestClassifier, RandomForestRegressor
from sklearn.metrics import accuracy_score, f1_score, mean_absolute_error, mean_squared_error, r2_score
from sklearn.model_selection import train_test_split
from sklearn.pipeline import Pipeline
from sklearn.preprocessing import OneHotEncoder

from scripts.config import METRICS_FILE, MODELS_DIR


def _feature_columns() -> tuple[list[str], list[str]]:
    numeric = [
        "impressions",
        "reach",
        "clicks",
        "spend",
        "posting_hour",
        "hashtag_count",
        "caption_length",
        "sentiment_score",
    ]
    categorical = ["platform", "content_type", "day_of_week"]
    return numeric, categorical


def train_models(df: pd.DataFrame) -> tuple[pd.DataFrame, dict]:
    out = df.copy()
    numeric, categorical = _feature_columns()
    target_reg = "engagement_total"
    target_cls = "is_campaign_success"
    out[target_cls] = (out["engagement_rate"] >= out["engagement_rate"].median()).astype(int)

    feature_cols = numeric + categorical
    X = out[feature_cols]

    preprocessor = ColumnTransformer(
        transformers=[
            ("num", "passthrough", numeric),
            ("cat", OneHotEncoder(handle_unknown="ignore"), categorical),
        ]
    )

    X_train, X_test, y_train, y_test = train_test_split(
        X, out[target_reg], test_size=0.2, random_state=42
    )
    reg_model = Pipeline(
        steps=[("prep", preprocessor), ("model", RandomForestRegressor(n_estimators=200, random_state=42))]
    )
    reg_model.fit(X_train, y_train)
    reg_pred = reg_model.predict(X_test)

    reg_metrics = {
        "mae": float(mean_absolute_error(y_test, reg_pred)),
        "rmse": float(mean_squared_error(y_test, reg_pred) ** 0.5),
        "r2": float(r2_score(y_test, reg_pred)),
    }

    X_train_c, X_test_c, y_train_c, y_test_c = train_test_split(
        X, out[target_cls], test_size=0.2, random_state=42, stratify=out[target_cls]
    )
    cls_model = Pipeline(
        steps=[("prep", preprocessor), ("model", RandomForestClassifier(n_estimators=200, random_state=42))]
    )
    cls_model.fit(X_train_c, y_train_c)
    cls_pred = cls_model.predict(X_test_c)

    cls_metrics = {
        "accuracy": float(accuracy_score(y_test_c, cls_pred)),
        "f1": float(f1_score(y_test_c, cls_pred)),
    }

    MODELS_DIR.mkdir(parents=True, exist_ok=True)
    joblib.dump(reg_model, MODELS_DIR / "engagement_regressor.joblib")
    joblib.dump(cls_model, MODELS_DIR / "campaign_classifier.joblib")

    out["predicted_engagement"] = reg_model.predict(X)
    out["predicted_campaign_success"] = cls_model.predict(X)

    metrics = {"regression": reg_metrics, "classification": cls_metrics}
    METRICS_FILE.parent.mkdir(parents=True, exist_ok=True)
    METRICS_FILE.write_text(json.dumps(metrics, indent=2), encoding="utf-8")
    return out, metrics

