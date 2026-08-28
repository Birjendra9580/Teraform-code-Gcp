variable "project_id" {
  description = "GCP project ID where the node pool will be deployed."
  type        = string
}

variable "region" {
  description = "GCP region/location of the parent GKE cluster."
  type        = string
}

variable "cluster_name" {
  description = "Name of the GKE cluster where the node pool will be attached."
  type        = string
}

variable "nodepool_name" {
  description = "Name of the GKE node pool."
  type        = string
}

variable "node_locations" {
  description = "Zones the node pool runs in. Empty = inherit from the cluster."
  type        = list(string)
  default     = []
}

variable "enable_autoscaling" {
  description = "Enable cluster autoscaling for this node pool. When false, node_count is fixed."
  type        = bool
  default     = false
}

variable "node_count" {
  description = "Fixed node count per zone when autoscaling is disabled."
  type        = number
  default     = 1
}

variable "min_node_count" {
  description = "Minimum nodes per zone when autoscaling is enabled."
  type        = number
  default     = 1
}

variable "max_node_count" {
  description = "Maximum nodes per zone when autoscaling is enabled."
  type        = number
  default     = 3
}

variable "machine_type" {
  description = "Machine type used for GKE worker nodes."
  type        = string
}

variable "disk_size_gb" {
  description = "Boot disk size in GB for each node."
  type        = number
  default     = 50
}

variable "disk_type" {
  description = "Boot disk type: pd-standard, pd-balanced, or pd-ssd."
  type        = string
  default     = "pd-ssd"
}

variable "image_type" {
  description = "Node image type."
  type        = string
  default     = "COS_CONTAINERD"
}

variable "service_account" {
  description = "Service account email attached to the nodes."
  type        = string
}

variable "oauth_scopes" {
  description = "OAuth scopes granted to the node service account."
  type        = list(string)
  default     = ["https://www.googleapis.com/auth/cloud-platform"]
}

variable "enable_integrity_monitoring" {
  description = "Enable Shielded VM integrity monitoring on nodes."
  type        = bool
  default     = true
}

variable "node_labels" {
  description = "Kubernetes labels applied to nodes."
  type        = map(string)
  default     = {}
}

variable "node_tags" {
  description = "Network tags applied to node VMs."
  type        = list(string)
  default     = []
}

variable "node_metadata" {
  description = "Compute metadata applied to node VMs."
  type        = map(string)
  default = {
    disable-legacy-endpoints = "true"
  }
}

variable "max_pods_per_node" {
  description = "Maximum pods schedulable per node."
  type        = number
  default     = 110
}

variable "upgrade_max_surge" {
  description = "Max surge nodes during an upgrade."
  type        = number
  default     = 1
}

variable "upgrade_max_unavailable" {
  description = "Max unavailable nodes during an upgrade."
  type        = number
  default     = 0
}
