resource "google_artifact_registry_repository" "app" {
  location      = var.region
  repository_id = "acortador"
  description   = "Imágenes Docker del frontend y backend"
  format        = "DOCKER"

  depends_on = [google_project_service.apis]
}