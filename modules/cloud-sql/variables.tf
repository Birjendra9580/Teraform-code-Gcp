variable "project_id" {
  description = "GCP project ID where the Cloud SQL instance will be managed."
  type        = string
}

variable "region" {
  description = "GCP region where the Cloud SQL instance is located."
  type        = string
}

variable "instance_name" {
  description = "Name of the Cloud SQL PostgreSQL instance."
  type        = string
}

variable "database_version" {
  description = "PostgreSQL database version (e.g. POSTGRES_18)."
  type        = string
}

variable "tier" {
  description = "Cloud SQL machine tier (e.g. db-custom-4-16384)."
  type        = string
}

variable "edition" {
  description = "Cloud SQL edition: ENTERPRISE or ENTERPRISE_PLUS."
  type        = string
  default     = "ENTERPRISE"
}

variable "availability_type" {
  description = "Availability type: ZONAL or REGIONAL."
  type        = string
  default     = "ZONAL"
}

variable "activation_policy" {
  description = "Instance activation policy: ALWAYS or NEVER."
  type        = string
  default     = "ALWAYS"
}

variable "disk_type" {
  description = "Disk type: PD_SSD or PD_HDD."
  type        = string
  default     = "PD_SSD"
}

variable "disk_size" {
  description = "Initial disk size in GB."
  type        = number
  default     = 100
}

variable "disk_autoresize" {
  description = "Whether disk autoresize is enabled."
  type        = bool
  default     = true
}

variable "database_flags" {
  description = "List of database flags to set on the instance."
  type = list(object({
    name  = string
    value = string
  }))
  default = []
}

variable "backup_enabled" {
  description = "Whether automated backups are enabled."
  type        = bool
  default     = true
}

variable "point_in_time_recovery_enabled" {
  description = "Whether point-in-time recovery is enabled."
  type        = bool
  default     = true
}

variable "backup_start_time" {
  description = "Backup window start time (HH:MM, UTC)."
  type        = string
  default     = "11:00"
}

variable "transaction_log_retention_days" {
  description = "Days of transaction logs retained for PITR."
  type        = number
  default     = 7
}

variable "retained_backups" {
  description = "Number of automated backups to retain."
  type        = number
  default     = 7
}

variable "ipv4_enabled" {
  description = "Whether a public IPv4 address is assigned."
  type        = bool
  default     = true
}

variable "private_network" {
  description = "VPC self_link/ID for private IP connectivity. Null disables private IP."
  type        = string
  default     = null
}

variable "allocated_ip_range" {
  description = "Name of the reserved VPC peering range used for the private IP."
  type        = string
  default     = null
}

variable "enable_private_path_for_google_cloud_services" {
  description = "Allow other Google Cloud services to reach this instance over private IP."
  type        = bool
  default     = false
}

variable "ssl_mode" {
  description = "SSL enforcement mode: ALLOW_UNENCRYPTED_AND_ENCRYPTED, ENCRYPTED_ONLY, or TRUSTED_CLIENT_CERTIFICATE_REQUIRED."
  type        = string
  default     = "ENCRYPTED_ONLY"
}

variable "authorized_networks" {
  description = "Public CIDRs allowed to connect to the instance."
  type = list(object({
    name  = string
    value = string
  }))
  default = []
}

variable "preferred_zone" {
  description = "Preferred zone for a ZONAL instance. Null lets GCP choose."
  type        = string
  default     = null
}

variable "maintenance_day" {
  description = "Preferred maintenance day (1=Mon ... 7=Sun, 0=any)."
  type        = number
  default     = 0
}

variable "maintenance_hour" {
  description = "Preferred maintenance hour in UTC."
  type        = number
  default     = 0
}

variable "maintenance_update_track" {
  description = "Maintenance update track: canary or stable."
  type        = string
  default     = "stable"
}

variable "deletion_protection_enabled" {
  description = "Cloud SQL API-level deletion protection."
  type        = bool
  default     = true
}

variable "deletion_protection" {
  description = "Terraform-level deletion protection."
  type        = bool
  default     = true
}

variable "labels" {
  description = "User labels applied to the instance."
  type        = map(string)
  default     = {}
}

variable "databases" {
  description = "Databases to create on the instance."
  type        = list(string)
  default     = []
}

variable "users" {
  description = "Database users to create. Passwords are ignored after creation."
  type = list(object({
    name     = string
    password = optional(string)
    type     = optional(string, "BUILT_IN")
  }))
  default = []
}
