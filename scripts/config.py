from pathlib import Path

PROJECT_ROOT = Path(__file__).resolve().parents[1]
DATA_DIR = PROJECT_ROOT / "data"
RAW_DIR = DATA_DIR / "raw_data"
CLEAN_DIR = DATA_DIR / "cleaned_data"
PROCESSED_DIR = DATA_DIR / "processed_data"
REPORTS_DIR = PROJECT_ROOT / "reports"
MODELS_DIR = PROJECT_ROOT / "models"

DEFAULT_RAW_FILE = RAW_DIR / "social_engagement_raw.csv"
CLEAN_FILE = CLEAN_DIR / "social_engagement_cleaned.csv"
FEATURE_FILE = PROCESSED_DIR / "social_engagement_features.csv"
PREDICTION_FILE = PROCESSED_DIR / "social_engagement_predictions.csv"
METRICS_FILE = REPORTS_DIR / "model_metrics.json"

REQUIRED_COLUMNS = [
    "post_id",
    "platform",
    "post_datetime",
    "content_type",
    "caption_text",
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

