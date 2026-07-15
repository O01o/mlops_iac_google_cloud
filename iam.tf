// Service Accounts

resource "google_service_account" "cloud_run_train_api_sa" {
  account_id = "cloud-run-train-api-sa"
  display_name = "Cloud Run Train API Service Account"
}

resource "google_service_account" "cloud_run_mlflow_tracker_sa" {
  account_id   = "cloud-run-mlflow-tracker-sa"
  display_name = "Cloud Run MLflow Tracker Service Account"
}

resource "google_service_account" "cloud_scheduler_sa" {
  account_id   = "cloud-scheduler-sa"
  display_name = "Cloud Scheduler Workflows Executer"
}

resource "google_service_account" "workflows_sa" {
  account_id = "workflows-sa"
  display_name = "Workflows Execution Service Account"
}

resource "google_service_account" "github_actions_sa" {
  account_id = "github-actions-sa"
  display_name = "Workflows Execution Service Account"
}

// Project IAM Members (Service Accounts Role)

data "google_project" "project" {
  project_id = var.project_id
}

resource "google_project_iam_member" "cloud_run_pubsub_publisher" {
  project = data.google_project.project.project_id
  role    = "roles/pubsub.publisher"
  member  = "serviceAccount:${google_service_account.cloud_run_train_api_sa.email}"
}

resource "google_project_iam_member" "cloud_scheduer_workflow_invoker" {
  project = data.google_project.project.project_id
  role = "roles/workflows.invoker"
  member = "serviceAccount:${google_service_account.cloud_scheduler_sa.email}"
}

resource "google_project_iam_member" "workflows_gce_admin" {
  project = data.google_project.project.project_id
  role = "roles/compute.admin"
  member = "serviceAccount:${google_service_account.workflows_sa.email}"
}

resource "google_project_iam_member" "workflows_cloud_sql_admin" {
  project = data.google_project.project.project_id
  role = "roles/cloudsql.admin"
  member = "serviceAccount:${google_service_account.workflows_sa.email}"
}

resource "google_project_iam_member" "workflows_pubsub_admin" {
  project = data.google_project.project.project_id
  role = "roles/pubsub.admin"
  member = "serviceAccount:${google_service_account.workflows_sa.email}"
}

resource "google_project_iam_member" "gce_gcs" {
  project = data.google_project.project.project_id
  role = "roles/storage.objectAdmin"
  member = "serviceAccount:${google_service_account.cloud_run_mlflow_tracker_sa.email}"
}

resource "google_project_iam_member" "gce_cloud_sql" {
  project = data.google_project.project.project_id
  role = "roles/cloudsql.client"
  member = "serviceAccount:${google_service_account.cloud_run_mlflow_tracker_sa.email}"
}

resource "google_project_iam_member" "ar_writer" {
  project = var.project_id
  role    = "roles/artifactregistry.writer"
  member  = "serviceAccount:${google_service_account.github_actions_sa.email}"
}

resource "google_project_iam_member" "run_admin" {
  project = var.project_id
  role    = "roles/run.admin"
  member  = "serviceAccount:${google_service_account.github_actions_sa.email}"
}

resource "google_project_iam_member" "sa_user" {
  project = var.project_id
  role    = "roles/iam.serviceAccountUser"
  member  = "serviceAccount:${google_service_account.github_actions_sa.email}"
}

resource "google_service_account_iam_member" "cloud_scheduer_token_creator" {
  service_account_id = google_service_account.cloud_scheduler_sa.name
  role               = "roles/iam.serviceAccountTokenCreator"
  member             = "serviceAccount:${google_service_account.cloud_scheduler_sa.email}"
}
