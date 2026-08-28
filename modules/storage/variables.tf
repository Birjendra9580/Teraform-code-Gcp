variable "project_id" {
  description = "GCP project ID where the Cloud Storage bucket will be managed."
  type        = string
}

variable "bucket_name" {
  description = "Globally unique name of the Cloud Storage bucket."
  type        = string
}

variable "location" {
  description = "GCP location or multi-region where the bucket is located."
  type        = string
}

variable "storage_class" {
  description = "Storage class of the bucket, such as STANDARD, NEARLINE, COLDLINE, or ARCHIVE."
  type        = string
  default     = "STANDARD"
}

variable "uniform_bucket_level_access" {
  description = "Whether uniform bucket-level access is enabled for the bucket."
  type        = bool
  default     = true
}

variable "versioning_enabled" {
  description = "Whether object versioning is enabled for the bucket."
  type        = bool
  default     = false
}

variable "lifecycle_age_days" {
  description = "Number of days after which the lifecycle action is applied to objects."
  type        = number
  default     = 0
}

variable "lifecycle_action" {
  description = "Lifecycle action to perform, such as Delete or SetStorageClass."
  type        = string
  default     = "Delete"
}

variable "labels" {
  description = "Labels to apply to the Cloud Storage bucket."
  type        = map(string)
  default     = {}
}
