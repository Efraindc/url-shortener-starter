output "artifact_registry_url" {
  description = "Dirección del repositorio de imágenes Docker"
  value       = "${var.region}-docker.pkg.dev/${var.project_id}/${google_artifact_registry_repository.app.repository_id}"
}