variable "gcp_project_id" {
  type        = string
  description = "The GCP project ID to apply this config to."
}

variable "gcp_region" {
  type        = string
  description = "The GCP region to apply this config to."
}

variable "gcp_zone" {
  type        = string
  description = "The GCP zone to apply this config to."
}

variable "machine_type" {
  type    = string
  default = "n1-standard-4"
}

variable "disable_apis" {
  type        = bool
  description = "Do we disable apis when we are done"
  default     = true
}

# You can search using
# gcloud compute images list --sort-by creationTimestamp --project ubuntu-os-cloud  --no-standard-images

variable "instance_family" {
  type    = string
  default = "ubuntu-2404-lts-amd64"
}

variable "instance_project_id" {
  type    = string
  default = "ubuntu-os-cloud"
}

variable "alloydb_user" {
  type    = string
  default = "alloy"
}

variable "alloydb_pass" {
  type = string
}

variable "alloydb_cpu_count" {
  type    = number
  default = 8
}

variable "db_flags" {
  type = map(any)
  default = {
    work_mem                                             = 65536
    default_statistics_target                            = 200
    "google_columnar_engine.enabled"                     = "on"
    "google_columnar_engine.enable_auto_columnarization" = "off"
    "google_columnar_engine.enable_vectorized_join"      = "on"
    "google_columnar_engine.memory_size_in_mb"           = 30720
    "google_columnar_engine.relations"                   = ""
  }
}
