variable "project_id" {
  description = "GCP project ID where the GKE cluster and related resources will be deployed."
  type        = string
}

variable "region" {
  description = "GCP region where the GKE cluster will be created."
  type        = string
}

variable "cluster_name" {
  description = "Name of the GKE cluster."
  type        = string
}

variable "network" {
  description = "VPC network ID/self_link where the GKE cluster will be deployed."
  type        = string
}

variable "subnetwork" {
  description = "Subnetwork name/self_link used by the GKE cluster nodes."
  type        = string
}

variable "pods_range_name" {
  description = "Name of the secondary IP range used for Kubernetes Pods."
  type        = string
}

variable "services_range_name" {
  description = "Name of the secondary IP range used for Kubernetes Services."
  type        = string
}

variable "node_locations" {
  description = "List of zones for the cluster's default node locations. Empty = provider default."
  type        = list(string)
  default     = []
}

variable "enable_private_nodes" {
  description = "Enable private GKE nodes (no public IPs)."
  type        = bool
  default     = false
}

variable "enable_private_endpoint" {
  description = "Restrict the control-plane endpoint to private access only."
  type        = bool
  default     = false
}

variable "master_ipv4_cidr_block" {
  description = "CIDR block for the private control-plane network. Only used when private networking is enabled."
  type        = string
  default     = null
}

variable "master_authorized_networks" {
  description = "List of CIDRs allowed to reach the control plane."
  type = list(object({
    cidr_block   = string
    display_name = string
  }))
  default = []
}

variable "release_channel" {
  description = "GKE release channel: RAPID, REGULAR, STABLE, or UNSPECIFIED."
  type        = string
  default     = "REGULAR"
}

variable "datapath_provider" {
  description = "Datapath provider. ADVANCED_DATAPATH enables Dataplane V2."
  type        = string
  default     = "ADVANCED_DATAPATH"
}

variable "cluster_dns" {
  description = "Cluster DNS provider: PROVIDER_UNSPECIFIED, PLATFORM_DEFAULT, or CLOUD_DNS."
  type        = string
  default     = "CLOUD_DNS"
}

variable "cluster_dns_scope" {
  description = "Cluster DNS scope: DNS_SCOPE_UNSPECIFIED, CLUSTER_SCOPE, or VPC_SCOPE."
  type        = string
  default     = "CLUSTER_SCOPE"
}

variable "enable_http_load_balancing" {
  description = "Enable the HTTP (L7) load balancing addon."
  type        = bool
  default     = true
}

variable "enable_horizontal_pod_autoscaling" {
  description = "Enable the horizontal pod autoscaling addon."
  type        = bool
  default     = true
}

variable "enable_dns_cache" {
  description = "Enable the NodeLocal DNSCache addon."
  type        = bool
  default     = true
}

variable "enable_gce_pd_csi_driver" {
  description = "Enable the Compute Engine persistent disk CSI driver addon."
  type        = bool
  default     = true
}

variable "logging_components" {
  description = "Logging components to enable."
  type        = list(string)
  default     = ["SYSTEM_COMPONENTS", "WORKLOADS"]
}

variable "monitoring_components" {
  description = "Monitoring components to enable."
  type        = list(string)
  default     = ["SYSTEM_COMPONENTS"]
}

variable "enable_managed_prometheus" {
  description = "Enable Google Cloud Managed Service for Prometheus."
  type        = bool
  default     = true
}

variable "enable_cost_management" {
  description = "Enable GKE cost allocation / cost management."
  type        = bool
  default     = true
}

variable "enable_l4_ilb_subsetting" {
  description = "Enable L4 internal load balancer subsetting."
  type        = bool
  default     = true
}

variable "deletion_protection" {
  description = "Prevent Terraform from deleting the cluster."
  type        = bool
  default     = true
}

variable "resource_labels" {
  description = "Labels applied to the cluster."
  type        = map(string)
  default     = {}
}
