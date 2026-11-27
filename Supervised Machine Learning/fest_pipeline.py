"""Simple no-scikit-learn college fest attendance ML pipeline."""
import json
import numpy as np
import pandas as pd
from threshold_model import ThresholdModel

DATA_FILE = "fest_registrations.csv"
MODEL_FILE = "fest_model.json"
FEATURES = ["reg_days_before", "hostel_distance_km"]

def load_data(path=DATA_FILE):
    return pd.read_csv(path)

def preprocess(data):
    X = data[FEATURES].to_numpy(dtype=float)
    y = data["attended"].to_numpy(dtype=int)
    return X, y

def train(X, y):
    # Train one threshold model per column and keep the best training accuracy.
    candidates = [ThresholdModel(i).fit(X[:210], y[:210]) for i in range(X.shape[1])]
    return max(candidates, key=lambda model: model.train_accuracy)

def evaluate(model, X_test, y_test):
    predictions = model.predict(X_test)
    accuracy = float(np.mean(predictions == y_test))
    print(f"Test accuracy: {accuracy:.3f}")
    return accuracy

def save_model(model, path=MODEL_FILE):
    payload = {
        "model_type": "threshold",
        "feature_index": model.feature_index,
        "feature_names": FEATURES,
        "threshold": model.threshold,
        "direction": model.direction,
        "train_accuracy": model.train_accuracy
    }
    with open(path, "w", encoding="utf-8") as file:
        json.dump(payload, file, indent=2)

def main():
    data = load_data()
    X, y = preprocess(data)
    model = train(X, y)
    evaluate(model, X[210:], y[210:])
    save_model(model)
    print(f"Saved best model to {MODEL_FILE}")

if __name__ == "__main__":
    main()
