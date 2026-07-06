# devops-intern-final

![CI](https://github.com/iampryce/Devops-intern-final/actions/workflows/ci.yml/badge.svg)
![Python](https://img.shields.io/badge/Python-3.12-3776AB?logo=python&logoColor=white)
![Docker](https://img.shields.io/badge/Docker-Container-2496ED?logo=docker&logoColor=white)
![GitHub Actions](https://img.shields.io/badge/CI%2FCD-GitHub%20Actions-2088FF?logo=githubactions&logoColor=white)
![Nomad](https://img.shields.io/badge/Nomad-Deployment-00CA8E?logo=hashicorp&logoColor=white)
![Grafana](https://img.shields.io/badge/Grafana-Dashboards-F46800?logo=grafana&logoColor=white)
![Loki](https://img.shields.io/badge/Loki-Logs-F5A623)
![MLflow](https://img.shields.io/badge/MLflow-Tracking-0194E2?logo=mlflow&logoColor=white)

**Name:** Oluwatobi Ogundimu
**Date:** 2026-07-05

A small end-to-end DevOps pipeline built as a final internship assessment:
source control -> Linux scripting -> containerization -> CI/CD -> Nomad
deployment -> log monitoring with Grafana Loki.


## 1. Git & GitHub

`hello.py` prints "Hello, DevOps!" and is tracked in this repo.
![alt text](screenshots/Intital_commit.png)
## 2. Linux & Shell Scripting

`scripts/sysinfo.sh` prints the current user, current date, and disk usage.

Run it with:

```bash
chmod +x scripts/sysinfo.sh
./scripts/sysinfo.sh
```
![alt text](screenshots/task-2.png)

## 3. Docker

Build the image locally:

```bash
docker build -t devops-intern-final .
```
![alt text](screenshots/docker-build-1.png)
```bash
docker run devops-intern-final
```
![alt text](screenshots/docker-run.png)


## 4. CI/CD with GitHub Actions

`.github/workflows/ci.yml` runs `hello.py` on every push using
![alt text](screenshots/github-actions.png)

## 5. Nomad Deployment

`nomad/hello.nomad` deploys the `devops-intern-final:v1` Docker image as
a minimal `service` job (100 MHz CPU / 64 MB memory), deployed on a cloud
server instance.

Docker and Nomad are installed on the server following the official
installation pages:

- Docker: https://docs.docker.com/engine/install/ubuntu/
- Nomad: https://developer.hashicorp.com/nomad/install

Setup on the server:

```bash
sudo usermod -aG docker $USER
git clone https://github.com/iampryce/Devops-intern-final.git
cd Devops-intern-final
docker build -t devops-intern-final:v1 .
nomad agent -dev &
```

Run and check the job:

```bash
nomad job run nomad/hello.nomad
nomad job status hello
nomad alloc logs <alloc-id>
```

![alt text](screenshots/nomad-status.png)

![alt text](screenshots/docker-images.png)

## 6. Monitoring with Grafana Loki

See [`monitoring/loki_setup.txt`](monitoring/loki_setup.txt) for the full
setup. Quick start:

```bash
cd monitoring
docker compose up -d
# Grafana: http://<server-ip>:3000 (admin/admin, then set a new password)
# Add data source: Connections -> Data sources -> Loki -> URL: http://loki:3100 -> Save & test
# Explore query: {container=~"hello.*"}
```
![alt text](screenshots/monitoring-1.png)


![alt text](screenshots/grafana-monitoring.png)


![atl text ](screenshots/monitoring-2.png)

## 7. Extra Credit: MLflow

`mlflow/train.py` logs a dummy experiment (a param and a metric) to MLflow.
Run on the same cloud server, in a venv (Ubuntu blocks system-wide pip
installs):

```bash
python3 -m venv ~/mlflow-venv
source ~/mlflow-venv/bin/activate
pip install mlflow

cd ~/Devops-intern-final
python mlflow/train.py
mlflow ui --host 0.0.0.0 --port 5000 --allowed-hosts "*" --cors-allowed-origins "*"
```

Then open `http://<server-ip>:5000` (port 5000 opened in the security group)
to view the logged run under the "Default" experiment.

![ml-flow](screenshots\mlflow.png)
