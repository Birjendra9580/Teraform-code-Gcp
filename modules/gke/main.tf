resource "google_container_cluster" "gke" {
  name     = var.cluster_name
  project  = var.project_id
  location = var.region

  # Control-plane / default node zones for the regional cluster.
  node_locations = length(var.node_locations) > 0 ? var.node_locations : null

  # We never use the default node pool; node pools are managed separately.
  remove_default_node_pool = true
  initial_node_count       = 1

  network    = var.network
  subnetwork = var.subnetwork

  networking_mode   = "VPC_NATIVE"
  datapath_provider = var.datapath_provider

  deletion_protection = var.deletion_protection

  ip_allocation_policy {
    cluster_secondary_range_name  = var.pods_range_name
    services_secondary_range_name = var.services_range_name
  }

  # Only emit private_cluster_config when private networking is actually requested.
  # A plain public cluster (current prod behaviour) leaves this block out.
  dynamic "private_cluster_config" {
    for_each = (var.enable_private_nodes || var.enable_private_endpoint) ? [1] : []
    content {
      enable_private_nodes    = var.enable_private_nodes
      enable_private_endpoint = var.enable_private_endpoint
      master_ipv4_cidr_block  = var.master_ipv4_cidr_block
    }
  }

  dynamic "master_authorized_networks_config" {
    for_each = length(var.master_authorized_networks) > 0 ? [1] : []
    content {
      dynamic "cidr_blocks" {
        for_each = var.master_authorized_networks
        content {
          cidr_block   = cidr_blocks.value.cidr_block
          display_name = cidr_blocks.value.display_name
        }
      }
    }
  }

  workload_identity_config {
    workload_pool = "${var.project_id}.svc.id.goog"
  }

  release_channel {
    channel = var.release_channel
  }

  dns_config {
    cluster_dns       = var.cluster_dns
    cluster_dns_scope = var.cluster_dns_scope
  }

  addons_config {
    http_load_balancing {
      disabled = !var.enable_http_load_balancing
    }
    horizontal_pod_autoscaling {
      disabled = !var.enable_horizontal_pod_autoscaling
    }
    dns_cache_config {
      enabled = var.enable_dns_cache
    }
    gce_persistent_disk_csi_driver_config {
      enabled = var.enable_gce_pd_csi_driver
    }
    # Dataplane V2 provides network policy; the calico addon stays disabled.
    network_policy_config {
      disabled = true
    }
  }

  logging_config {
    enable_components = var.logging_components
  }

  monitoring_config {
    enable_components = var.monitoring_components

    managed_prometheus {
      enabled = var.enable_managed_prometheus
    }
  }

  cost_management_config {
    enabled = var.enable_cost_management
  }

  enable_l4_ilb_subsetting = var.enable_l4_ilb_subsetting

  # Shielded nodes are enabled by default on this provider version.
  enable_shielded_nodes = true

  resource_labels = var.resource_labels

  lifecycle {
    ignore_changes = [initial_node_count]
  }
}
