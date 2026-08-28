output "cluster_name" {
  description = "Name of the GKE cluster."
  value       = google_container_cluster.gke.name
}

output "cluster_id" {
  description = "Fully qualified GKE cluster ID."
  value       = google_container_cluster.gke.id
}

output "cluster_endpoint" {
  description = "IP address of the GKE control plane endpoint."
  value       = google_container_cluster.gke.endpoint
}

output "cluster_location" {
  description = "Location (region) of the GKE cluster."
  value       = google_container_cluster.gke.location
}

output "cluster_ca_certificate" {
  description = "Base64-encoded public CA certificate of the cluster."
  value       = google_container_cluster.gke.master_auth[0].cluster_ca_certificate
  sensitive   = true
}
