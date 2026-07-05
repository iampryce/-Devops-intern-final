# devops-intern-final


**Name:** Oluwatobi Ogundimu
**Date:** 2026-07-05

A small end-to-end DevOps pipeline built as a final internship assessment:
source control -> Linux scripting -> containerization -> CI/CD -> Nomad
deployment -> log monitoring with Grafana Loki.


## 1. Git & GitHub

`hello.py` prints "Hello, DevOps!" and is tracked in this repo.
![alt text](Intital_commit.png)
## 2. Linux & Shell Scripting

`scripts/sysinfo.sh` prints the current user, current date, and disk usage.

Run it with:

```bash
chmod +x scripts/sysinfo.sh
./scripts/sysinfo.sh
```
![alt text](task-2.png)

## 3. Docker

Build the image locally:

```bash
docker build -t devops-intern-final .
```

```bash
docker run devops-intern-final
```

![alt text](container-running.png)

## 4. CI/CD with GitHub Actions

`.github/workflows/ci.yml` runs `hello.py` on every push using
`actions/setup-python`. The status badge at the top of this README reflects
the latest run.

## 5. Nomad Deployment

`nomad/hello.nomad` deploys the container as a minimal `service` job (100 MHz
CPU / 64 MB memory).

```bash
nomad job run nomad/hello.nomad
nomad job status hello
```

## 6. Monitoring with Grafana Loki

See [`monitoring/loki_setup.txt`](monitoring/loki_setup.txt) for the full
setup. Quick start:

```bash
cd monitoring
docker compose up -d
# Grafana: http://localhost:3000 (admin/admin) -> add Loki data source at http://loki:3100
# Explore query: {container="hello"}
```

## 7. Extra Credit: MLflow

`mlflow/train.py` logs a dummy experiment (a param and a metric) to MLflow.

```bash
pip install mlflow
python mlflow/train.py
mlflow ui
```

Then open `http://localhost:5000` to view the logged run.
