output "mlflow_tracker_internal_ip" {
  value = google_compute_instance.mlflow_tracker.network_interface.0.network_ip
}

output "mlflow_tracker_name" {
  value = google_compute_instance.mlflow_tracker.name
}

output "mlflow_backend_store_name" {
  value = google_sql_database_instance.mlflow_backend_store.name
}