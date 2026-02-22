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

  scratch_disk {
    interface = "NVME"
  }

  network_interface {
    network = "default"

    access_config {}
  }

  service_account {
    email  = var.sa_email_gce_mlflow_tracker
    scopes = ["cloud-platform"]
  }
}