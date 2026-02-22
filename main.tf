terraform {
    required_providers {
        google = {
            source = "hashicorp/google"
            version = "~> 5.0"
        }
    }
}

provider "google" {
    alias = "mlops"
    project = var.project_id
    region = var.region
    zone = var.zone
}

module "storage" {
  source = "./storage"
  storage_bucket_location = var.region
}

module "network" {
    source = "./network"
}

module "compute" {
  source = "./compute"
  image_root_path = "${var.region}-docker.pkg.dev/${var.project_id}"
  cloud_run_location = var.region
  vpc_id = module.network.vpc_id
  vpc_self_link = module.network.vpc_self_link
  subnet_id = module.network.subnet_id
  repository_id_train_api = module.storage.repository_id_train_api
  repository_id_eval_api = module.storage.repository_id_eval_api
  sa_email_gce_mlflow_tracker = google_service_account.gce_mlflow_tracker_sa.email

  depends_on = [module.network]
}

module "pipeline" {
  source = "./pipeline"
  sa_email_cloud_run_train_api = google_service_account.cloud_run_train_api_sa.email
  sa_email_pubsub_invoker = google_service_account.pubsub_invoker_sa.email
  sa_email_workflows_workflow_batch = google_service_account.workflows_sa.email
}
