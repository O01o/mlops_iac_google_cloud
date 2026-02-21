resource "google_artifact_registry_repository" "preprocessor" {
  repository_id = "mlops_preprocessor"
  format        = "DOCKER"

  lifecycle {
    prevent_destroy = false
  }
}

resource "google_artifact_registry_repository" "train_batch" {
  repository_id = "mlops_train_batch"
  format        = "DOCKER"

  lifecycle {
    prevent_destroy = false
  }
}

resource "google_artifact_registry_repository" "train_api" {
  repository_id = "mlops_train_api"
  format        = "DOCKER"

  lifecycle {
    prevent_destroy = false
  }
}

resource "google_artifact_registry_repository" "eval_api" {
  repository_id = "mlops_eval_api"
  format        = "DOCKER"

  lifecycle {
    prevent_destroy = false
  }
}
