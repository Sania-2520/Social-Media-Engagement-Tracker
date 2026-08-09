import pandas as pd
from vaderSentiment.vaderSentiment import SentimentIntensityAnalyzer


analyzer = SentimentIntensityAnalyzer()


def score_sentiment(text: str) -> float:
    return analyzer.polarity_scores(text)["compound"]


def label_sentiment(score: float) -> str:
    if score >= 0.05:
        return "Positive"
    if score <= -0.05:
        return "Negative"
    return "Neutral"


def apply_sentiment(df: pd.DataFrame, text_col: str = "caption_text") -> pd.DataFrame:
    out = df.copy()
    out["sentiment_score"] = out[text_col].fillna("").astype(str).apply(score_sentiment)
    out["sentiment_label"] = out["sentiment_score"].apply(label_sentiment)
    return out

