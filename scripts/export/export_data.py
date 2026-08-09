import pandas as pd

from scripts.config import CLEAN_FILE, FEATURE_FILE, PREDICTION_FILE


def export_clean_data(df: pd.DataFrame) -> None:
    CLEAN_FILE.parent.mkdir(parents=True, exist_ok=True)
    df.to_csv(CLEAN_FILE, index=False)


def export_feature_data(df: pd.DataFrame) -> None:
    FEATURE_FILE.parent.mkdir(parents=True, exist_ok=True)
    df.to_csv(FEATURE_FILE, index=False)


def export_prediction_data(df: pd.DataFrame) -> None:
    PREDICTION_FILE.parent.mkdir(parents=True, exist_ok=True)
    df.to_csv(PREDICTION_FILE, index=False)

