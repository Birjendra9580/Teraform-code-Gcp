###############################################################################
# UAT environment - standalone stack (own project, own state).
# Mirrors the structure of the running prod setup in prj-ddithena-i3, with
# non-overlapping IP ranges and a fixed 4-node worker pool.
###############################################################################

locals {
  vpc_name    = "${var.name_prefix}-vpc"
  subnet_name = "${var.name_prefix}-private-subnet-01"

  pods_range_name     = "${var.name_prefix}-gke-pods-range"
  services_range_name = "${var.name_prefix}-gke-services-range"

  # Baseline rules equivalent to the user-managed prod rules
  # (ice-allow-internal / iap-ssh / health-check / nodeport / http-https).
  # Built via a helper so every object has an identical shape.
  _fw = [
    { name = "allow-internal", source_ranges = ["10.0.0.0/8"], target_tags = null, allow = [{ protocol = "all", ports = null }] },
    { name = "allow-iap-ssh", source_ranges = ["35.235.240.0/20"], target_tags = ["gke-node", "ssh"], allow = [{ protocol = "tcp", ports = ["22"] }] },
    { name = "allow-health-check", source_ranges = ["130.211.0.0/22", "35.191.0.0/16"], target_tags = ["gke-node"], allow = [{ protocol = "tcp", ports = ["80", "443"] }] },
    { name = "allow-nodeport", source_ranges = ["130.211.0.0/22", "35.191.0.0/16"], target_tags = ["gke-node"], allow = [{ protocol = "tcp", ports = ["30000-32767"] }] },
    { name = "allow-http-https", source_ranges = ["0.0.0.0/0"], target_tags = ["http-server", "https-server"], allow = [{ protocol = "tcp", ports = ["80", "443"] }] },
  ]

  default_firewall_rules = [
    for r in local._fw : {
      name                    = "${var.name_prefix}-${r.name}"
      direction               = "INGRESS"
      priority                = 1000
      disabled                = false
      source_ranges           = r.source_ranges
      destination_ranges      = null
      source_tags             = null
      target_tags             = r.target_tags
      target_service_accounts = null
      allow                   = [for a in r.allow : { protocol = a.protocol, ports = a.ports }]
      deny                    = []
      enable_logging          = false
    }
  ]
}

###############################################################################
# Network
###############################################################################

module "network" {
  source = "../../modules/network"

  project_id = var.project_id
  region     = var.region

  vpc_name    = local.vpc_name
  subnet_name = local.subnet_name
  subnet_cidr = var.subnet_cidr

  pods_range_name = local.pods_range_name
  pods_cidr       = var.pods_cidr

  services_range_name = local.services_range_name
  services_cidr       = var.services_cidr
}

###############################################################################
# Private Services Access (Cloud SQL private IP)
###############################################################################

module "private_service_access" {
  source = "../../modules/private-service-access"

  project_id    = var.project_id
  network       = module.network.vpc_self_link
  range_name    = "${var.name_prefix}-sql-private-range"
  prefix_length = var.sql_psa_cidr_prefix_length
  address       = var.sql_psa_address
}

###############################################################################
# NAT (stable egress IP for parity with prod)
###############################################################################

module "nat_ip" {
  source = "../../modules/static-ip"

  project_id   = var.project_id
  name         = "${var.name_prefix}-nat-ip-1"
  address_type = "REGIONAL"
  region       = var.region
}

module "nat" {
  source = "../../modules/nat-gateway"

  project_id  = var.project_id
  region      = var.region
  router_name = "${var.name_prefix}-router"
  nat_name    = "${var.name_prefix}-nat-1"
  network     = module.network.vpc_self_link

  nat_ip_allocate_option             = var.nat_ip_allocate_option
  nat_ips                            = var.nat_ip_allocate_option == "MANUAL_ONLY" ? [module.nat_ip.self_link] : []
  source_subnetwork_ip_ranges_to_nat = "LIST_OF_SUBNETWORKS"

  subnetworks = [
    {
      name                    = module.network.subnet_self_link
      source_ip_ranges_to_nat = ["ALL_IP_RANGES"]
    },
  ]

  log_enable = true
  log_filter = "ERRORS_ONLY"
}

###############################################################################
# Firewall
###############################################################################

module "firewall" {
  source = "../../modules/firewall"

  project_id = var.project_id
  network    = module.network.vpc_self_link

  # Baseline rules below; extra rules can be appended via var.firewall_rules.
  rules = concat(local.default_firewall_rules, var.firewall_rules)
}

###############################################################################
# GKE node service account
###############################################################################

module "node_sa" {
  source = "../../modules/services_accounts"

  project_id   = var.project_id
  sa_name      = "${var.name_prefix}-gke-node-sa"
  display_name = "${var.name_prefix}-gke-node-sa"
  roles        = var.node_sa_roles
}

###############################################################################
# GKE cluster
###############################################################################

module "gke" {
  source = "../../modules/gke"

  project_id   = var.project_id
  region       = var.region
  cluster_name = "${var.name_prefix}-gke-cluster"

  network    = module.network.vpc_self_link
  subnetwork = module.network.subnet_self_link

  pods_range_name     = module.network.pods_range_name
  services_range_name = module.network.services_range_name

  node_locations       = var.node_zones
  release_channel      = var.release_channel
  enable_private_nodes = var.enable_private_nodes
  deletion_protection  = var.gke_deletion_protection

  resource_labels = var.common_labels
}

###############################################################################
# GKE worker node pool (fixed size)
###############################################################################

module "node_pool" {
  source = "../../modules/nodepool"

  project_id    = var.project_id
  region        = var.region
  cluster_name  = module.gke.cluster_name
  nodepool_name = var.node_pool_name

  node_locations     = var.node_pool_zones
  enable_autoscaling = false
  node_count         = var.node_count

  machine_type = var.node_machine_type
  disk_type    = var.node_disk_type
  disk_size_gb = var.node_disk_size_gb
  image_type   = "COS_CONTAINERD"

  service_account = module.node_sa.service_account_email
  oauth_scopes = [
    "https://www.googleapis.com/auth/userinfo.email",
    "https://www.googleapis.com/auth/cloud-platform",
  ]

  max_pods_per_node = var.node_max_pods_per_node

  node_labels = {
    environment = "uat"
    managed-by  = "terraform"
    workload    = "general"
  }
  node_tags = ["gke-node", var.name_prefix]
}

###############################################################################
# Cloud SQL (PostgreSQL) - same shape as prod ice-postgres
###############################################################################

module "cloud_sql" {
  source = "../../modules/cloud-sql"

  project_id       = var.project_id
  region           = var.region
  instance_name    = var.sql_instance_name
  database_version = var.sql_database_version
  tier             = var.sql_tier
  edition          = var.sql_edition

  availability_type = var.sql_availability_type
  disk_type         = "PD_SSD"
  disk_size         = var.sql_disk_size
  disk_autoresize   = true

  database_flags = [
    { name = "cloudsql.iam_authentication", value = "on" },
  ]

  backup_enabled                 = true
  point_in_time_recovery_enabled = true
  backup_start_time              = "11:00"
  transaction_log_retention_days = 7
  retained_backups               = 7

  ipv4_enabled                                  = true
  private_network                               = module.network.vpc_self_link
  allocated_ip_range                            = module.private_service_access.range_name
  enable_private_path_for_google_cloud_services = true
  ssl_mode                                      = "ENCRYPTED_ONLY"
  authorized_networks                           = var.sql_authorized_networks

  maintenance_day          = 0
  maintenance_hour         = 0
  maintenance_update_track = "stable"

  deletion_protection         = var.sql_deletion_protection
  deletion_protection_enabled = var.sql_deletion_protection

  labels    = var.common_labels
  databases = var.sql_databases
  users = var.sql_root_password == "" ? [] : [
    { name = "postgres", password = var.sql_root_password, type = "BUILT_IN" },
  ]

  depends_on = [module.private_service_access]
}
