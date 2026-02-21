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

  depends_on = [module.network]
}
