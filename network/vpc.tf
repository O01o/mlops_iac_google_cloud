resource "google_compute_network" "vpc" {
  name = "mlops_vpc"
}

resource "google_compute_subnetwork" "subnet" {
  name = "mlops_subnet"
  ip_cidr_range = "10.0.0.0/16"
  network = google_compute_network.vpc.id
}

resource "google_compute_global_address" "private_ip_address" {
  name = "private-ip-address"
  purpose = "VPC_PEERING"
  address = "INTERNAL"
  prefix_length = 16
  network = google_compute_network.vpc.id
}

resource "google_service_networking_connection" "private_vpc_connection" {
  network = google_compute_network.vpc.id
  service = "servicenetworking.googleapis.com"
  reserved_peering_ranges = [google_compute_global_address.private_ip_address.name]
}
