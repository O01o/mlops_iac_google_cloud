terraform {
    required_providers {
        google = {
            source = "hashicorp/google"
            version = "~> 5.0"
        }
    }
}

provider "google" {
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
  mlflow_artifact_store_bucket = module.storage.mlflow_artifact_store_bucket
  db_password = var.db_password
  sa_email_gce_mlflow_tracker = google_service_account.gce_mlflow_tracker_sa.email

  depends_on = [module.network]
}

module "pipeline" {
  source = "./pipeline"
  project_id = var.project_id
  region = var.region
  zone = var.zone
  vpc_id = module.network.vpc_id
  subnet_id = module.network.subnet_id
  mlflow_tracker_internal_ip = module.compute.mlflow_tracker_internal_ip
  mlflow_tracker_name = module.compute.mlflow_tracker_name
  mlflow_backend_store_name = module.compute.mlflow_backend_store_name
  sa_email_cloud_scheduler = google_service_account.cloud_scheduler_sa.email
  sa_email_workflows_workflow_mlflow_resource_controller = google_service_account.workflows_sa.email

  depends_on = [module.compute]
}
