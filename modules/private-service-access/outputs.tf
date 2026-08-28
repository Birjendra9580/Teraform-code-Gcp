output "range_name" {
  description = "Name of the reserved VPC peering range."
  value       = google_compute_global_address.psa_range.name
}

output "peering_range_cidr" {
  description = "The reserved CIDR (address/prefix)."
  value       = "${google_compute_global_address.psa_range.address}/${google_compute_global_address.psa_range.prefix_length}"
}

output "connection_id" {
  description = "ID of the service networking connection."
  value       = google_service_networking_connection.psa.id
}
