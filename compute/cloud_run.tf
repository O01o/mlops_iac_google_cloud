resource "google_cloud_run_v2_service" "train_api" {
  name     = "train-api"
  location = var.cloud_run_location

  template {
    containers {
      # image = "${var.image_root_path}/${var.repository_id_train_api}/train-api:latest"
      image = "us-docker.pkg.dev/cloudrun/container/hello"
    }
  }
}

resource "google_cloud_run_v2_service" "eval_api" {
  name     = "eval-api"
  location = var.cloud_run_location

  template {
    containers {
      # image = "${var.image_root_path}/${var.repository_id_eval_api}/eval-api:latest"
      image = "us-docker.pkg.dev/cloudrun/container/hello"
    }
  }
}

resource "google_cloud_run_v2_service" "mlflow_tracker" {
  name = "mlflow-tracker"
  location = var.cloud_run_location

  template {
    containers {
      image = "${var.cloud_run_location}-docker.pkg.dev/${var.project_id}/mlflow-repo/custom-mlflow:v0.0.2"

      env {
        name  = "BACKEND_STORE_URI"
        value = "mysql+pymysql://${urlencode(var.db_user)}:${urlencode(var.db_password)}@${var.db_ip}/${var.db_name}?ssl_ca=/etc/ssl/certs/isrgrootx1.pem&ssl_verify_cert=true&ssl_verify_identity=true"
      }

      env {
        name  = "ARTIFACT_ROOT"
        value = "gs://${var.bucket_name}/artifacts"
      }

      env {
        name  = "MLFLOW_SKIP_DB_UPGRADE"
        value = "true"
      }

      ports {
        container_port = 8080
      }
    }
  }
}