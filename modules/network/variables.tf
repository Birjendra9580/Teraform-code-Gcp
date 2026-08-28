variable "project_id" {
    description = "provide the projec id"
    type        = string
}

variable "region" {
    description = "provide the region"
    type        = string
}

variable "vpc_name" {
    description = "provide the vpc name"
    type        = string
}

variable "subnet_name" {
    description = "provide the subnet name"
    type        = string
}

variable "subnet_cidr" {
    description = "provide the subnet cidr"
    type        = string
}

variable "pods_range_name" {
    description = "provide the range name of pods "
    type        = string
}

variable "pods_cidr" {
    description = "provide the cidr of pods "
    type        = string
}

variable "services_range_name" {
    description = "provide the range name of services "
    type        = string
}

variable "services_cidr" {
    description = "provide the cidr of services "
    type        = string
}


