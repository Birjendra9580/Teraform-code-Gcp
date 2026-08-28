output "instance_name" {
  description = "Cloud SQL instance name."
  value       = google_sql_database_instance.postgres.name
}

output "instance_connection_name" {
  description = "Cloud SQL instance connection name."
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

output "database_name" {
  description = "Database name."
  value       = google_sql_database.database.name
}

output "database_user" {
  description = "Database username."
  value       = google_sql_user.user.name
}