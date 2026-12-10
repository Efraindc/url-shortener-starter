resource "random_password" "shared_secret" {
  length  = 40
  special = false
}

resource "google_secret_manager_secret" "shared_secret" {
  secret_id = "shared-secret"

  replication {
    auto {}
  }
  # depends_on = [google_project_service.xxx]   # usa el recurso real de apis.tf
}

resource "google_secret_manager_secret_version" "shared_secret" {
  secret      = google_secret_manager_secret.shared_secret.id
  secret_data = random_password.shared_secret.result
}
