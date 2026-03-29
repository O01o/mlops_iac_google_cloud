resource "google_sql_database_instance" "mlflow_backend_store" {
  name = "mlflow-backend-store"
  database_version = "MYSQL_8_4"
  deletion_protection = false

  settings {
    tier = var.cloud_sql_tier
    disk_type = var.cloud_sql_disk_type
    disk_size = var.cloud_sql_disk_size

    ip_configuration {
      ipv4_enabled = false
      private_network = var.vpc_self_link
      enable_private_path_for_google_cloud_services = true
    }
  }
}

resource "google_sql_database" "mlflow_db" {
  name     = "mlflow"
  instance = google_sql_database_instance.mlflow_backend_store.name
}

resource "google_sql_user" "mlflow_user" {
  name     = "mlflow"
  instance = google_sql_database_instance.mlflow_backend_store.name
  password = var.db_password
}
