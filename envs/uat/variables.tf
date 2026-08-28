###############################################################################
# Core / identity
###############################################################################

variable "project_id" {
  description = "GCP project ID for the UAT environment. Client supplies this."
  type        = string
}

variable "region" {
  description = "GCP region for all regional resources."
  type        = string
  default     = "us-central1"
}

variable "name_prefix" {
  description = "Prefix applied to every resource name."
  type        = string
  default     = "uat-ice"
}

variable "node_zones" {
  description = "Zones the cluster's default node locations span."
  type        = list(string)
  default     = ["us-central1-a", "us-central1-b"]
}

variable "common_labels" {
  description = "Labels applied to resources that support them."
  type        = map(string)
  default = {
    environment = "uat"
    application = "ice"
    managed-by  = "terraform"
  }
}

###############################################################################
# Networking
###############################################################################

variable "subnet_cidr" {
  description = "Primary CIDR of the UAT private subnet."
  type        = string
  default     = "10.10.0.0/20"
}

variable "pods_cidr" {
  description = "Secondary range for GKE pods."
  type        = string
  default     = "10.20.0.0/16"
}

variable "services_cidr" {
  description = "Secondary range for GKE services."
  type        = string
  default     = "10.30.0.0/20"
}

variable "sql_psa_cidr_prefix_length" {
  description = "Prefix length for the Cloud SQL private-services-access range."
  type        = number
  default     = 16
}

variable "sql_psa_address" {
  description = "Start address of the Cloud SQL PSA range. Null lets GCP pick a free block."
  type        = string
  default     = "10.62.0.0"
}

###############################################################################
# NAT
###############################################################################

variable "nat_ip_allocate_option" {
  description = "AUTO_ONLY or MANUAL_ONLY. MANUAL_ONLY reserves a stable egress IP (prod parity)."
  type        = string
  default     = "MANUAL_ONLY"
}

###############################################################################
# GKE
###############################################################################

variable "release_channel" {
  description = "GKE release channel."
  type        = string
  default     = "REGULAR"
}

variable "enable_private_nodes" {
  description = "Whether GKE nodes are private (no public IP). Prod currently runs public nodes."
  type        = bool
  default     = false
}

variable "gke_deletion_protection" {
  description = "Protect the UAT cluster from terraform destroy."
  type        = bool
  default     = true
}

###############################################################################
# Node pool
###############################################################################

variable "node_pool_name" {
  description = "Name of the UAT worker node pool."
  type        = string
  default     = "uat-worker-pool"
}

variable "node_count" {
  description = "Fixed number of nodes in the UAT worker pool."
  type        = number
  default     = 4
}

variable "node_pool_zones" {
  description = "Zones the worker pool runs in. Single zone keeps node_count exact."
  type        = list(string)
  default     = ["us-central1-a"]
}

variable "node_machine_type" {
  description = "Machine type for UAT worker nodes."
  type        = string
  default     = "e2-standard-2"
}

variable "node_disk_type" {
  description = "Boot disk type for UAT worker nodes."
  type        = string
  default     = "pd-ssd"
}

variable "node_disk_size_gb" {
  description = "Boot disk size (GB) for UAT worker nodes."
  type        = number
  default     = 50
}

variable "node_max_pods_per_node" {
  description = "Max pods per node."
  type        = number
  default     = 32
}

variable "node_sa_roles" {
  description = "Project IAM roles granted to the GKE node service account."
  type        = list(string)
  default = [
    "roles/artifactregistry.reader",
    "roles/container.defaultNodeServiceAccount",
    "roles/secretmanager.secretAccessor",
  ]
}

###############################################################################
# Firewall
###############################################################################

variable "firewall_rules" {
  description = "Firewall rules for the UAT VPC (GKE also auto-creates its own gke-*/k8s-fw-* rules)."
  type = list(object({
    name                    = string
    direction               = optional(string, "INGRESS")
    priority                = optional(number, 1000)
    disabled                = optional(bool, false)
    source_ranges           = optional(list(string))
    destination_ranges      = optional(list(string))
    source_tags             = optional(list(string))
    target_tags             = optional(list(string))
    target_service_accounts = optional(list(string))
    allow = optional(list(object({
      protocol = string
      ports    = optional(list(string))
    })), [])
    deny = optional(list(object({
      protocol = string
      ports    = optional(list(string))
    })), [])
    enable_logging = optional(bool, false)
  }))
  default = []
}

###############################################################################
# Cloud SQL
###############################################################################

variable "sql_instance_name" {
  description = "Name of the UAT Cloud SQL instance."
  type        = string
  default     = "uat-ice-postgres"
}

variable "sql_database_version" {
  description = "PostgreSQL version (matches prod)."
  type        = string
  default     = "POSTGRES_18"
}

variable "sql_tier" {
  description = "Machine tier (matches prod)."
  type        = string
  default     = "db-custom-4-16384"
}

variable "sql_edition" {
  description = "Cloud SQL edition."
  type        = string
  default     = "ENTERPRISE"
}

variable "sql_disk_size" {
  description = "Data disk size in GB."
  type        = number
  default     = 100
}

variable "sql_availability_type" {
  description = "ZONAL or REGIONAL."
  type        = string
  default     = "ZONAL"
}

variable "sql_deletion_protection" {
  description = "Protect the SQL instance from deletion (API + terraform)."
  type        = bool
  default     = true
}

variable "sql_databases" {
  description = "Databases to create on the UAT instance."
  type        = list(string)
  default     = ["dd_ithina_uat"]
}

variable "sql_root_password" {
  description = "Password for the built-in 'postgres' user. Leave empty to manage it outside Terraform."
  type        = string
  default     = ""
  sensitive   = true
}

variable "sql_authorized_networks" {
  description = "Public CIDRs allowed to reach the UAT SQL instance."
  type = list(object({
    name  = string
    value = string
  }))
  default = []
}
