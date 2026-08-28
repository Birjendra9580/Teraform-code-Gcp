variable "region" {
    description = "provide the region"
    type        = string
}

variable "router_name" {
    description = "provide the router name"
    type        = string
}

variable "nat_name" {
    description = "provide the nat name"
    type        = string
}

variable "network" {
    description = "VPC network ID where the NAT Gateway resources will be attached."
    type        = string
}
