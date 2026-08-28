###############################################################################
# UAT environment values.
#
# >>> The client MUST set project_id below. Everything else has a sensible
#     default that mirrors the running prod setup (prj-ddithena-i3).
###############################################################################

# ---- REQUIRED: set this to the UAT project the client creates -----------------
project_id = "REPLACE_ME-uat-project-id"

# ---- Location ----------------------------------------------------------------
region     = "us-central1"
node_zones = ["us-central1-a", "us-central1-b"]

# ---- Naming ----------------------------------------------------------------
name_prefix = "uat-ice"

# ---- Network ranges (non-overlapping with prod's 172.16/172.17/172.20/172.30 / 10.60) ----
subnet_cidr                = "10.10.0.0/20"
pods_cidr                  = "10.20.0.0/16"
services_cidr              = "10.30.0.0/20"
sql_psa_address            = "10.62.0.0"
sql_psa_cidr_prefix_length = 16

# ---- NAT -------------------------------------------------------------------
# MANUAL_ONLY = a reserved, stable egress IP (matches prod). Set to AUTO_ONLY
# if you do not need a fixed egress IP for UAT.
nat_ip_allocate_option = "MANUAL_ONLY"

# ---- GKE -----------------------------------------------------------------
release_channel         = "REGULAR"
enable_private_nodes    = false # prod runs public nodes today
gke_deletion_protection = true

# ---- Worker node pool: UAT wants 4 nodes, same shape as prod ----------------
node_pool_name         = "uat-worker-pool"
node_count             = 4
node_pool_zones        = ["us-central1-a"] # single zone => exactly 4 nodes
node_machine_type      = "e2-standard-2"
node_disk_type         = "pd-ssd"
node_disk_size_gb      = 50
node_max_pods_per_node = 32

# ---- Cloud SQL: same configuration as prod ice-postgres --------------------
sql_instance_name       = "uat-ice-postgres"
sql_database_version    = "POSTGRES_18"
sql_tier                = "db-custom-4-16384"
sql_edition             = "ENTERPRISE"
sql_disk_size           = 100
sql_availability_type   = "ZONAL"
sql_deletion_protection = true
sql_databases           = ["dd_ithina_uat"]

# Set the built-in 'postgres' password here (or via TF_VAR_sql_root_password /
# -var). Leave "" to manage it manually in the console after apply.
sql_root_password = ""

# Public IPs allowed to reach the UAT SQL instance (optional).
sql_authorized_networks = [
  # { name = "office", value = "203.0.113.10" },
]

# ---- Firewall -------------------------------------------------------------
# Empty list => the module applies its baseline set:
#   <prefix>-allow-internal / -allow-iap-ssh / -allow-health-check /
#   -allow-nodeport / -allow-http-https
# Add/override by populating this list (same object shape as the module).
firewall_rules = []
