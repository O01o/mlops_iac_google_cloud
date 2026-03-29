output "mlflow_artifact_store_bucket" {
    value = google_storage_bucket.mlflow_artifact_store.name
}

output "repository_id_preprocessor" {
    value = google_artifact_registry_repository.preprocessor.repository_id
}

output "repository_id_train_batch" {
    value = google_artifact_registry_repository.train_batch.repository_id
}

output "repository_id_train_api" {
    value = google_artifact_registry_repository.train_api.repository_id
}

output "repository_id_eval_api" {
    value = google_artifact_registry_repository.eval_api.repository_id
}
