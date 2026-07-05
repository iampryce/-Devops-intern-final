import random

import mlflow

with mlflow.start_run():
    accuracy = round(random.uniform(0.8, 0.99), 4)
    mlflow.log_param("model_type", "dummy-classifier")
    mlflow.log_metric("accuracy", accuracy)
    print(f"Logged dummy run with accuracy={accuracy}")
