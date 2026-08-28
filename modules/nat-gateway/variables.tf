variable "project_id" {
  description = "GCP project ID where the router and NAT are created."
  type        = string
}

variable "region" {
  description = "GCP region for the router and NAT."
  type        = string
}

variable "router_name" {
  description = "Name of the Cloud Router."
  type        = string
}

variable "nat_name" {
  description = "Name of the Cloud NAT."
  type        = string
}

variable "network" {
  description = "VPC network ID/self_link the router attaches to."
  type        = string
}

variable "nat_ip_allocate_option" {
  description = "How NAT IPs are allocated: AUTO_ONLY or MANUAL_ONLY."
  type        = string
  default     = "AUTO_ONLY"
}

variable "nat_ips" {
  description = "Self-links of reserved external addresses for NAT. Required when nat_ip_allocate_option = MANUAL_ONLY."
  type        = list(string)
  default     = []
}

variable "source_subnetwork_ip_ranges_to_nat" {
  description = "Which subnet ranges to NAT: ALL_SUBNETWORKS_ALL_IP_RANGES, ALL_SUBNETWORKS_ALL_PRIMARY_IP_RANGES, or LIST_OF_SUBNETWORKS."
  type        = string
  default     = "ALL_SUBNETWORKS_ALL_IP_RANGES"
}

variable "subnetworks" {
  description = "Subnetworks to NAT when using LIST_OF_SUBNETWORKS."
  type = list(object({
    name                    = string
    source_ip_ranges_to_nat = list(string)
  }))
  default = []
}

variable "log_enable" {
  description = "Enable Cloud NAT logging."
  type        = bool
  default     = true
}

variable "log_filter" {
  description = "NAT log filter: ERRORS_ONLY, TRANSLATIONS_ONLY, or ALL."
  type        = string
  default     = "ERRORS_ONLY"
}
