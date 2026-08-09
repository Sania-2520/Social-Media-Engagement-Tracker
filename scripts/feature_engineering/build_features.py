import numpy as np
import pandas as pd


def build_features(df: pd.DataFrame) -> pd.DataFrame:
    out = df.copy()

    out["engagement_total"] = out["likes"] + out["comments"] + out["shares"] + out["saves"]
    out["engagement_rate"] = np.where(out["reach"] > 0, out["engagement_total"] / out["reach"], 0.0)
    out["ctr"] = np.where(out["impressions"] > 0, out["clicks"] / out["impressions"], 0.0)
    out["follower_growth"] = out["followers_after"] - out["followers_before"]
    out["follower_growth_pct"] = np.where(
        out["followers_before"] > 0, out["follower_growth"] / out["followers_before"], 0.0
    )

    out["posting_hour"] = out["post_datetime"].dt.hour
    out["day_of_week"] = out["post_datetime"].dt.day_name()
    out["month"] = out["post_datetime"].dt.month
    out["year"] = out["post_datetime"].dt.year

    out["caption_length"] = out["caption_text"].str.len()
    out["hashtag_count"] = out["caption_text"].str.count(r"#\w+")

    return out

