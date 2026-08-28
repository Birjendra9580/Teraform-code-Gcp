output "vpc_name" {
  description = "UAT VPC name."
  value       = module.network.vpc_name
}

output "subnet_name" {
  description = "UAT private subnet name."
  value       = module.network.subnet_name
}

output "nat_external_ip" {
  description = "Stable egress IP used by Cloud NAT (MANUAL_ONLY mode)."
  value       = var.nat_ip_allocate_option == "MANUAL_ONLY" ? module.nat_ip.ip_address : null
}

output "gke_cluster_name" {
  description = "UAT GKE cluster name."
  value       = module.gke.cluster_name
}

output "gke_cluster_endpoint" {
  description = "UAT GKE control-plane endpoint."
  value       = module.gke.cluster_endpoint
}

output "gke_get_credentials_command" {
  description = "Command to configure kubectl for the UAT cluster."
  value       = "gcloud container clusters get-credentials ${module.gke.cluster_name} --region ${var.region} --project ${var.project_id}"
}

output "node_service_account" {
  description = "Service account attached to UAT nodes."
  value       = module.node_sa.service_account_email
}

output "sql_instance_connection_name" {
  description = "Cloud SQL connection name (project:region:instance)."
  value       = module.cloud_sql.instance_connection_name
}

output "sql_private_ip" {
  description = "Private IP of the UAT Cloud SQL instance."
  value       = module.cloud_sql.private_ip_address
}

output "sql_databases" {
  description = "Databases created on the UAT Cloud SQL instance."
  value       = module.cloud_sql.database_names
}
