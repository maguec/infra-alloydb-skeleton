resource "google_service_account" "lab_service_account" {
  project      = var.gcp_project_id
  account_id   = "account-${random_id.server.hex}"
  display_name = "Service Account ${random_id.server.hex}"
}

resource "google_project_iam_binding" "database" {
  project = var.gcp_project_id
  role    = "roles/alloydb.admin"

  members = [
    "serviceAccount:${google_service_account.lab_service_account.email}"
  ]
}

resource "google_project_iam_binding" "aibinding" {
  project = var.gcp_project_id
  role    = "roles/aiplatform.user"

  members = [
    "serviceAccount:${google_service_account.lab_service_account.email}"
  ]
}
