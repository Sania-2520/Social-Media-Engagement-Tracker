import numpy as np
import pandas as pd


NUMERIC_COLS = [
    "impressions",
    "reach",
    "likes",
    "comments",
    "shares",
    "saves",
    "clicks",
    "spend",
    "followers_before",
    "followers_after",
]


def clean_social_data(df: pd.DataFrame) -> pd.DataFrame:
    out = df.copy()

    out["post_datetime"] = pd.to_datetime(out["post_datetime"], errors="coerce")
    out = out.dropna(subset=["post_id", "platform", "post_datetime"])

    for col in NUMERIC_COLS:
        out[col] = pd.to_numeric(out[col], errors="coerce")
        out[col] = out[col].fillna(0)
        out[col] = np.where(out[col] < 0, 0, out[col])

    out["caption_text"] = out["caption_text"].fillna("").astype(str)
    out = out.drop_duplicates(subset=["post_id", "platform", "post_datetime"], keep="last")
    out["platform"] = out["platform"].str.strip().str.title()
    out["content_type"] = out["content_type"].fillna("Unknown").str.strip().str.lower()

    return out.reset_index(drop=True)

