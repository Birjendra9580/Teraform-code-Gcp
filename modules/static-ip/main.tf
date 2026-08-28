resource "google_compute_global_address" "global" {
  count = var.address_type == "GLOBAL" ? 1 : 0

  name         = var.name
  project      = var.project_id
  address_type = "EXTERNAL"
  ip_version   = var.ip_version
}

resource "google_compute_address" "regional" {
  count = var.address_type == "REGIONAL" ? 1 : 0

  name         = var.name
  project      = var.project_id
  region       = var.region
  address_type = "EXTERNAL"
  ip_version   = var.ip_version
}