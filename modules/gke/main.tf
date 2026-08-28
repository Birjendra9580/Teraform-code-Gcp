resource "google_container_cluster" "gke" {
    name     = var.cluster_name
    location = var.region
  
    remove_default_node_pool = true
    initial_node_count       = 1

    network    = var.network
    subnetwork = var.subnetwork

    networking_mode = "VPC_NATIVE"

    ip_allocation_policy {
      cluster_secondary_range_name  = var.pods_range_name
      services_secondary_range_name = var.services_range_name
    }

    private_cluster_config {
      enable_private_nodes    = var.enable_private_nodes
      enable_private_endpoint = var.enable_private_endpoint
      master_ipv4_cidr_block  = var.master_ipv4_cidr_block
    }

    workload_identity_config {
      workload_pool = "${var.project_id}.svc.id.goog"
    }

    release_channel {
      channel = "REGULAR"
    }

    monitoring_service  = "monitoring.googleapis.com/kubernetes"
    logging_service     = "logging.googleapis.com/kubernetes"

    deletion_protection = true
}