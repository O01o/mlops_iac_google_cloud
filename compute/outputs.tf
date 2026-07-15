output "mlflow_tracking_uri" {
  value       = google_cloud_run_v2_service.mlflow_tracker.uri
  description = "MLflow Tracking Server URI"
}