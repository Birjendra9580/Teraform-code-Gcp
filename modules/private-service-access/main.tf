# Reserves an internal IP range and peers the VPC with the Service Networking
# API so managed services (e.g. Cloud SQL) can be reached over private IP.

resource "google_compute_global_address" "psa_range" {
  name          = var.range_name
  project       = var.project_id
  purpose       = "VPC_PEERING"
  address_type  = "INTERNAL"
  prefix_length = var.prefix_length
  address       = var.address
  network       = var.network
}

resource "google_service_networking_connection" "psa" {
  network                 = var.network
  service                 = "servicenetworking.googleapis.com"
  reserved_peering_ranges = [google_compute_global_address.psa_range.name]

  deletion_policy = "ABANDON"
}
