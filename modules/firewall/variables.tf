variable "project_id" {
  description = "GCP project ID where the firewall rules are created."
  type        = string
}

variable "network" {
  description = "VPC network name/self_link the firewall rules attach to."
  type        = string
}

variable "rules" {
  description = "List of firewall rules to create."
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
