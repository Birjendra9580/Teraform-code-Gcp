output "node_pool_name" {
  description = "Name of the GKE node pool."
  value       = google_container_node_pool.nodepool.name
}

output "node_pool_id" {
  description = "Fully qualified node pool ID."
  value       = google_container_node_pool.nodepool.id
}

output "instance_group_urls" {
  description = "Instance group URLs backing the node pool."
  value       = google_container_node_pool.nodepool.instance_group_urls
}
