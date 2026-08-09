import pandas as pd

from scripts.config import DEFAULT_RAW_FILE, REQUIRED_COLUMNS


def load_raw_data(path=DEFAULT_RAW_FILE) -> pd.DataFrame:
    df = pd.read_csv(path)
    missing = [c for c in REQUIRED_COLUMNS if c not in df.columns]
    if missing:
        raise ValueError(f"Missing required columns: {missing}")
    return df

