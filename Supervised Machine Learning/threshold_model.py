import numpy as np

class ThresholdModel:
    """One-feature classifier that learns the best threshold and direction."""
    def __init__(self, feature_index=0):
        self.feature_index = feature_index
        self.threshold = None
        self.direction = None
        self.train_accuracy = None

    def fit(self, X, y):
        X = np.asarray(X, dtype=float)
        y = np.asarray(y, dtype=int)
        values = X[:, self.feature_index]
        thresholds = np.linspace(values.min(), values.max(), 100)

        best_accuracy = -1
        for threshold in thresholds:
            for direction in ("below", "above"):
                if direction == "below":
                    predictions = (values < threshold).astype(int)
                else:
                    predictions = (values >= threshold).astype(int)
                accuracy = np.mean(predictions == y)
                if accuracy > best_accuracy:
                    best_accuracy = accuracy
                    self.threshold = float(threshold)
                    self.direction = direction
        self.train_accuracy = float(best_accuracy)
        return self

    def predict(self, X):
        if self.threshold is None:
            raise ValueError("Call fit(X, y) before predict(X).")
        X = np.asarray(X, dtype=float)
        values = X[:, self.feature_index]
        if self.direction == "below":
            return (values < self.threshold).astype(int)
        return (values >= self.threshold).astype(int)
