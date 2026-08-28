variable "project_id" {
    description = "GCP project ID where the GKE cluster and related resources will be deployed."
    type        = string
}

variable "region" {
    description = "GCP region where the GKE cluster will be created."
    type        = string
}

variable "cluster_name" {
    description = "Name of the GKE."
    type        = string
}

variable "network" {
    description = "VPC network ID where the GKE cluster will be deployed."
    type        = string
}

variable "subnetwork" {
    description = "Subnetwork name used by the GKE cluster nodes."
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

variable "master_ipv4_cidr_block" {
    description = "CIDR block assigned to the private GKE control plane (master) network."
    type        = string
}

variable "enable_private_nodes" {
    description = "Enable private GKE nodes without public IP addresses."
    type        = bool
}

variable "enable_private_endpoint" {
    description = "Enable private access to the GKE control plane endpoint within the VPC network."
    type        = bool
}


