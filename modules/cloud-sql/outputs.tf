output "instance_name" {
  description = "Cloud SQL instance name."
  value       = google_sql_database_instance.postgres.name
}

output "instance_connection_name" {
  description = "Cloud SQL instance connection name (project:region:instance)."
  value       = google_sql_database_instance.postgres.connection_name
}

output "instance_self_link" {
  description = "Self-link of the Cloud SQL instance."
  value       = google_sql_database_instance.postgres.self_link
}

output "private_ip_address" {
  description = "Private IP address of the Cloud SQL instance."
  value       = google_sql_database_instance.postgres.private_ip_address
}

output "public_ip_address" {
  description = "Public IP address of the Cloud SQL instance (if ipv4 enabled)."
  value       = google_sql_database_instance.postgres.public_ip_address
}

output "database_names" {
  description = "Databases created on the instance."
  value       = [for d in google_sql_database.databases : d.name]
}
