# Partial backend config. Real values live in backend.hcl and are supplied with:
#   terraform init -backend-config=backend.hcl
terraform {
  backend "gcs" {}
}
