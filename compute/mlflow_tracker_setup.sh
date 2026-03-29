#!/bin/bash
set -e

# setup uv
apt-get update
apt-get install -y curl
curl -LsSf https://astral.sh/uv/install.sh | sh
export PATH="/root/.local/bin:$PATH"
source "$HOME/.cargo/env"

# set working directory
mkdir -p /opt/mlflow
cd /opt/mlflow

# hosting
nohup uv run \
    --with mlflow \
    --with google-cloud-storage \
    --with pymysql \
    mlflow server \
    --host 0.0.0.0 \
    --port ${mlflow_port} \
    --backend-store-uri mysql+pymysql://${db_user}:${db_pass}@${db_ip}/${db_name} \
    --default-artifact-root gs://${artifact_bucket}/artifacts \
    > /var/log/mlflow.log 2>&1 &
