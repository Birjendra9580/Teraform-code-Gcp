output "ip_address" {
  description = "The allocated static IP address."
  value = var.address_type == "GLOBAL" ? (
    google_compute_global_address.global[0].address
    ) : (
    google_compute_address.regional[0].address
  )
}

output "self_link" {
  description = "Self-link of the allocated static IP address."
  value = var.address_type == "GLOBAL" ? (
    google_compute_global_address.global[0].self_link
    ) : (
    google_compute_address.regional[0].self_link
  )
}

output "name" {
  description = "Name of the allocated static IP address."
  value       = var.name
}

output "address_type" {
  description = "Scope of the static IP address."
  value       = var.address_type
}