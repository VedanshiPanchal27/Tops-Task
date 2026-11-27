"""Load fest_model.json and predict attendance for three students."""
import json
import numpy as np

with open("fest_model.json", "r", encoding="utf-8") as file:
    model = json.load(file)

# Feature order matches the CSV: [reg_days_before, hostel_distance_km].
students = np.array([
    [3, 2],    # 2 km away, registered 3 days before
    [10, 7],   # 7 km away, registered 10 days before
    [25, 12]   # 12 km away, registered 25 days before
], dtype=float)

feature_index = model["feature_index"]
values = students[:, feature_index]
if model["direction"] == "below":
    predictions = (values < model["threshold"]).astype(int)
else:
    predictions = (values >= model["threshold"]).astype(int)

for student, prediction in zip(students, predictions):
    print(f"Student (distance={student[1]:g} km, reg_days_before={student[0]:g}): "
          f"{'Attended' if prediction == 1 else 'Did not attend'}")
