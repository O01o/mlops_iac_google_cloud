resource "google_compute_instance" "mlflow_tracker" {
  name = "mlflow-tracker"
  machine_type = var.mlflow_tracker_machine_type

  boot_disk {
    initialize_params {
      image = "ubuntu-os-cloud/ubuntu-2204-lts"
      type = var.mlflow_tracker_disk_type
      size = var.mlflow_tracker_disk_size
    }
  }

  network_interface {
    network    = var.vpc_id
    subnetwork = var.subnet_id
    access_config {}
  }

  metadata_startup_script = templatefile("${path.module}/mlflow_tracker_setup.sh", {
    mlflow_port     = "5000"
    db_user         = "mlflow"
    db_pass         = var.db_password
    db_ip           = google_sql_database_instance.mlflow_backend_store.private_ip_address
    db_name         = "mlflow"
    artifact_bucket = var.mlflow_artifact_store_bucket
  })

  service_account {
    email  = var.sa_email_gce_mlflow_tracker
    scopes = ["cloud-platform"]
  }

  tags = ["mlflow-server"]

  depends_on = [
    google_sql_database.mlflow_db,
    google_sql_user.mlflow_user
  ]
}