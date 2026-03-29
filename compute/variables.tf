variable "image_root_path" {
  type = string
}

variable "cloud_run_location" {
  type = string
}

variable "vpc_id" {
  type = string
}

variable "vpc_self_link" {
  type = string
}

variable "subnet_id" {
  type = string
}

variable "repository_id_train_api" {
  type = string
}

variable "repository_id_eval_api" {
  type = string
}

variable "mlflow_tracker_machine_type" {
  type = string
  default = "e2-small"
}

variable "mlflow_tracker_disk_type" {
  type = string
  default = "pd-standard"

  validation {
    condition = contains(["pd-balanced", "pd-standard"], var.mlflow_tracker_disk_type)
    error_message = "choose 'pd-balanced' or 'pd-standard'"
  }
}

variable "mlflow_tracker_disk_size" {
  type = number
  default = 10

  validation {
    condition = var.mlflow_tracker_disk_size >= 10
    error_message = "choose 10(GB) or more"
  }
}

variable "cloud_sql_tier" {
  type = string
  default = "db-f1-micro"
}

variable "cloud_sql_disk_type" {
  type = string
  default = "PD_HDD"

  validation {
    condition = contains(["PD_SSD", "PD_HDD"], var.cloud_sql_disk_type)
    error_message = "choose 'PD_SSD' or 'PD_HDD'"
  }
}

variable "cloud_sql_disk_size" {
  type = number
  default = 10

  validation {
    condition = var.cloud_sql_disk_size >= 10
    error_message = "choose 10(GB) or more"
  }
}

variable "db_password" {
  type = string
}

variable "mlflow_artifact_store_bucket" {
  type = string
}

variable "sa_email_gce_mlflow_tracker" {
  type = string
}