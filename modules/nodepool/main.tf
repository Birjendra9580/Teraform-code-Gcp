resource "google_container_node_pool" "nodepool" {
  name     = var.nodepool_name
  cluster  = var.cluster_name
  location = var.region
  project  = var.project_id

  # Restrict the pool to specific zones (empty = inherit cluster node locations).
  node_locations = length(var.node_locations) > 0 ? var.node_locations : null

  # Fixed size when autoscaling is off; autoscaling block owns the count otherwise.
  node_count = var.enable_autoscaling ? null : var.node_count

  dynamic "autoscaling" {
    for_each = var.enable_autoscaling ? [1] : []
    content {
      min_node_count = var.min_node_count
      max_node_count = var.max_node_count
    }
  }

  management {
    auto_repair  = true
    auto_upgrade = true
  }

  max_pods_per_node = var.max_pods_per_node

  upgrade_settings {
    max_surge       = var.upgrade_max_surge
    max_unavailable = var.upgrade_max_unavailable
    strategy        = "SURGE"
  }

  node_config {
    machine_type    = var.machine_type
    disk_size_gb    = var.disk_size_gb
    disk_type       = var.disk_type
    image_type      = var.image_type
    service_account = var.service_account
    oauth_scopes    = var.oauth_scopes

    labels   = var.node_labels
    tags     = var.node_tags
    metadata = var.node_metadata

    shielded_instance_config {
      enable_secure_boot          = true
      enable_integrity_monitoring = var.enable_integrity_monitoring
    }

    workload_metadata_config {
      mode = "GKE_METADATA"
    }
  }

  lifecycle {
    ignore_changes = [initial_node_count]
  }
}
