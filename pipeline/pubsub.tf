resource "google_pubsub_topic_iam_member" "cloud_run_pubsub" {
  topic = google_pubsub_topic.ml_job_topic.name
  role = "roles/pubsub.publisher"
  member = "serviceAccount:${var.sa_email_cloud_run_train_api}"
}

resource "google_pubsub_topic" "ml_job_topic" {
  name = "mlops-job-topic"
}

resource "google_pubsub_subscription" "preprocessor_sub" {
  name  = "preprocessor-subscription"
  topic = google_pubsub_topic.ml_job_topic.name

  push_config {
    push_endpoint = "https://workflowexecutions.googleapis.com/v1/${google_workflows_workflow.batch.id}/executions"
    
    oidc_token {
      service_account_email = var.sa_email_pubsub_invoker
    }
  }
}

