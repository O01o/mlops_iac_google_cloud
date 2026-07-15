variable "project_id" {
  type = string
}

variable "image_root_path" {
  type = string
}

variable "cloud_run_location" {
  type = string
}

variable "repository_id_train_api" {
  type = string
}

variable "repository_id_eval_api" {
  type = string
}

variable "mlflow_tracker_cpu" {
  type        = string
  default     = "1"
}

variable "mlflow_tracker_memory" {
  type        = string
  default     = "2Gi"
}

variable "mlflow_tracker_ephemeral_storage_limit" {
  type        = string
  default     = "10Gi"
}

variable "db_user" {
  type = string
}

variable "db_ip" {
  type = string
}

variable "db_name" {
  type = string
}

variable "db_password" {
  type = string
}

variable "bucket_name" {
  type = string
}

variable "sa_email_cloud_run_mlflow_tracker" {
  type = string
}