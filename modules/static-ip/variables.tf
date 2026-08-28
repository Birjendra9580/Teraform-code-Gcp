variable "project_id" {
  description = "GCP project ID where the static IP address will be managed."
  type        = string
}

variable "name" {
  description = "Name of the static IP address."
  type        = string
}

variable "address_type" {
  description = "Scope of the static IP address. Use REGIONAL for regional addresses or GLOBAL for global addresses."
  type        = string

  validation {
    condition     = contains(["REGIONAL", "GLOBAL"], var.address_type)
    error_message = "address_type must be either REGIONAL or GLOBAL."
  }
}

variable "region" {
  description = "GCP region for a regional static IP address. Not required for global addresses."
  type        = string
  default     = null
}

variable "ip_version" {
  description = "IP version of the static address."
  type        = string
  default     = "IPV4"

  validation {
    condition     = contains(["IPV4", "IPV6"], var.ip_version)
    error_message = "ip_version must be either IPV4 or IPV6."
  }
}