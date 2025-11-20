resource "google_alloydb_cluster" "alloydb" {
  cluster_id = "alloydb-${random_id.server.hex}"
  location   = join("-", slice(split("-", var.gcp_zone), 0, 2))
  project    = var.gcp_project_id
  #network    = "projects/${data.google_project.project.number}/global/networks/${google_compute_network.vpc.name}"
  #network_config {
  #  network = google_compute_network.vpc.id
  #}

  deletion_protection = false

  psc_config {
    psc_enabled = true
  }

  initial_user {
    user     = var.alloydb_user
    password = var.alloydb_pass
  }

}

resource "google_alloydb_instance" "alloydb" {
  cluster       = google_alloydb_cluster.alloydb.name
  instance_id   = "alloydb-i-${random_id.server.hex}"
  instance_type = "PRIMARY"

  machine_config {
    cpu_count = var.alloydb_cpu_count
  }

  client_connection_config {
    ssl_config {
      ssl_mode = "ALLOW_UNENCRYPTED_AND_ENCRYPTED"
    }
  }

  database_flags = {
    work_mem                                             = var.db_flags["work_mem"]
    default_statistics_target                            = var.db_flags["default_statistics_target"]
    "google_columnar_engine.enabled"                     = var.db_flags["google_columnar_engine.enabled"]
    "google_columnar_engine.memory_size_in_mb"           = var.db_flags["google_columnar_engine.memory_size_in_mb"]
    "google_columnar_engine.relations"                   = var.db_flags["google_columnar_engine.relations"]
    "google_columnar_engine.enable_auto_columnarization" = var.db_flags["google_columnar_engine.enable_auto_columnarization"]
    "google_columnar_engine.enable_vectorized_join"      = var.db_flags["google_columnar_engine.enable_vectorized_join"]
  }

  depends_on = [google_project_iam_binding.aibinding, google_network_connectivity_service_connection_policy.psc]
}
