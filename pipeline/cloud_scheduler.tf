resource "google_cloud_scheduler_job" "mlflow_resources_observer_job" {
  name = "mlops-mlflow-resources-observer-job"
  description = ""
  schedule = "*/20 * * * *"
  time_zone = "Asia/Tokyo"
  attempt_deadline = "320s"

  retry_config {
    retry_count = 3
  }
  
  # call Workflows workflow
  http_target {
    http_method = "POST"
    uri = "https://workflowexecutions.googleapis.com/v1/${google_workflows_workflow.mlflow_resources_controller_workflow.id}/executions"

    oidc_token {
      service_account_email = var.sa_email_cloud_scheduler
    }
  }
}