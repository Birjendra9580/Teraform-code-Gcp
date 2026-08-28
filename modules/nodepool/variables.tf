variable "region" {
    description = "GCP region where the GKE node pool will be deployed."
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

variable "machine_type" {
    description = "Machine type used for GKE worker nodes"
    type        = string
}

variable "disk_size_gb" {
    description = "Boot disk size in GB for each node in the node pool."
    type        = number
}

variable "min_node_count" {
    description = "Minimum number of nodes for cluster autoscaling in the node pool."
    type        = number
}

variable "max_node_count" {
    description = "Maximum number of nodes allowed for cluster autoscaling in the node pool."
    type        = number
}

variable "service_account" {
    description = "Service account email attached to the GKE worker nodes for accessing GCP services."
    type        = string
}


