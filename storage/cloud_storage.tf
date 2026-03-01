resource "random_id" "gcs_bucket_suffix" {
  byte_length = 12
}

resource "google_storage_bucket" "mlflow_artifact_store" {
  name     = "mlops_bucket_${random_id.gcs_bucket_suffix.hex}"
  location = var.storage_bucket_location
}

resource "google_storage_bucket_object" "dataset_folder" {
  name   = "datasets/"
  content = " "
  bucket = google_storage_bucket.mlflow_artifact_store.name
}

resource "google_storage_bucket_object" "experiment_folder" {
  name   = "experiments/"
  content = " "
  bucket = google_storage_bucket.mlflow_artifact_store.name
}
