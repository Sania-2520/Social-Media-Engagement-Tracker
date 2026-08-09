from scripts.export.export_data import export_clean_data, export_feature_data, export_prediction_data
from scripts.feature_engineering.build_features import build_features
from scripts.ingestion.load_data import load_raw_data
from scripts.ml.train_models import train_models
from scripts.nlp.sentiment import apply_sentiment
from scripts.preprocessing.clean_data import clean_social_data


def main() -> None:
    print("Loading raw data...")
    raw = load_raw_data()

    print("Cleaning data...")
    clean = clean_social_data(raw)
    export_clean_data(clean)

    print("Building features...")
    feat = build_features(clean)

    print("Applying sentiment analysis...")
    feat = apply_sentiment(feat)
    export_feature_data(feat)

    print("Training ML models...")
    pred, metrics = train_models(feat)
    export_prediction_data(pred)

    print("Pipeline completed.")
    print("Model metrics:", metrics)


if __name__ == "__main__":
    main()

