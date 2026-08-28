variable "project_id" {
  description = "GCP project ID where the Artifact Registry repository will be managed."
  type        = string
}

variable "location" {
  description = "GCP region or multi-region where the Artifact Registry repository is located."
  type        = string
}

variable "repository_id" {
  description = "Unique ID of the Artifact Registry repository."
  type        = string
}

variable "description" {
  description = "Description of the Artifact Registry repository."
  type        = string
  default     = ""
}

variable "format" {
  description = "Artifact Registry repository format, such as DOCKER, MAVEN, NPM, PYTHON, or other supported formats."
  type        = string
  default     = "DOCKER"
}

variable "labels" {
  description = "Labels to apply to the Artifact Registry repository."
  type        = map(string)
  default     = {}
}