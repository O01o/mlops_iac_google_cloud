FROM ghcr.io/mlflow/mlflow

RUN pip install --no-cache-dir \
    google-cloud-storage \
    pymysql \
    cryptography

ENTRYPOINT ["sh", "-c", "mlflow server --host 0.0.0.0 --port ${PORT:-8080} --backend-store-uri $BACKEND_STORE_URI --default-artifact-root $ARTIFACT_ROOT"]