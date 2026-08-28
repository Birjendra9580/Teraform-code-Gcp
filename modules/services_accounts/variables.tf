variable "project_id" {
    description = "provide the projec id"
    type        = string
}

variable "sa_name" {
    description = "Unique service account ID used to create the GCP service account."
    type        = string
}

variable "display_name" {
    description = "Human-readable display name for the service account shown in the GCP Console."
    type        = string
}

variable "roles" {
    description = "List of IAM roles to assign to the service account for required permissions."
    type        = list(string)
}
