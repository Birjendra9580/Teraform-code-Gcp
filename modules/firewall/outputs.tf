output "rule_names" {
  description = "Names of the firewall rules created."
  value       = [for r in google_compute_firewall.rules : r.name]
}

output "rule_self_links" {
  description = "Self-links of the firewall rules created."
  value       = { for k, r in google_compute_firewall.rules : k => r.self_link }
}
