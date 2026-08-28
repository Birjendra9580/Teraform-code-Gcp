variable "project_id" {
  description = "GCP project ID that owns the reserved range."
  type        = string
}

variable "network" {
  description = "VPC network self_link/ID to peer with Service Networking."
  type        = string
}

variable "range_name" {
  description = "Name of the reserved VPC peering range."
  type        = string
}

variable "prefix_length" {
  description = "Prefix length of the reserved range (e.g. 16)."
  type        = number
  default     = 16
}

variable "address" {
  description = "Optional explicit start address for the reserved range. Null lets GCP pick."
  type        = string
  default     = null
}
