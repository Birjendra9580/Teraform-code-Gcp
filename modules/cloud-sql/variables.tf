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
  description = "PostgreSQL database version."
  type        = string
}

variable "tier" {
  description = "Cloud SQL machine tier."
  type        = string
}

variable "availability_type" {
  description = "Availability type of the Cloud SQL instance, such as ZONAL or REGIONAL."
  type        = string
}

variable "disk_type" {
  description = "Disk type used by the Cloud SQL instance."
  type        = string
}

variable "disk_size" {
  description = "Initial disk size in GB."
  type        = number
}

variable "disk_autoresize" {
  description = "Whether Cloud SQL disk autoresizing is enabled."
  type        = bool
}

variable "backup_enabled" {
  description = "Whether automated backups are enabled."
  type        = bool
}

variable "point_in_time_recovery_enabled" {
  description = "Whether point-in-time recovery is enabled."
  type        = bool
}

variable "ipv4_enabled" {
  description = "Whether a public IPv4 address is enabled for the Cloud SQL instance."
  type        = bool
}

variable "private_network" {
  description = "VPC network used for private IP connectivity. Set to null when private IP is not used."
  type        = string
  default     = null
}

variable "maintenance_day" {
  description = "Preferred maintenance day."
  type        = number
  default     = 7
}

variable "maintenance_hour" {
  description = "Preferred maintenance hour in UTC."
  type        = number
  default     = 0
}

variable "maintenance_update_track" {
  description = "Maintenance update track."
  type        = string
  default     = "stable"
}

variable "deletion_protection_enabled" {
  description = "Enables Cloud SQL deletion protection at the instance settings level."
  type        = bool
  default     = true
}

variable "deletion_protection" {
  description = "Prevents Terraform from deleting the Cloud SQL instance."
  type        = bool
  default     = true
}

variable "database_name" {
  description = "Name of the PostgreSQL database."
  type        = string
}

variable "database_user" {
  description = "Name of the PostgreSQL database user."
  type        = string
}

variable "database_password" {
  description = "Password for the PostgreSQL database user."
  type        = string
  sensitive   = true
}