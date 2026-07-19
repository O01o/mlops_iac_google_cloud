FROM ghcr.io/mlflow/mlflow

COPY certs/isrgrootx1.pem /etc/ssl/certs/isrgrootx1.pem

RUN pip install --no-cache-dir \
    google-cloud-storage \
    pymysql \
    cryptography

ENTRYPOINT ["sh", "-c", "mlflow server --host 0.0.0.0 --port 8080 --backend-store-uri $BACKEND_STORE_URI?ssl_ca=/etc/ssl/certs/isrgrootx1.pem&ssl_verify_cert=true&ssl_verify_identity=true --default-artifact-root $ARTIFACT_ROOT"]