output "artifact_registry_url" {
  description = "Dirección del repositorio de imágenes Docker"
  value       = "${var.region}-docker.pkg.dev/${var.project_id}/${google_artifact_registry_repository.app.repository_id}"
}

output "db_connection_name" {
  description = "Nombre de conexión de Cloud SQL (para DB_HOST=/cloudsql/...)"
  value       = google_sql_database_instance.db.connection_name
}

output "db_password_secret" {
  description = "Secreto de Secret Manager con la contraseña de la base de datos"
  value       = google_secret_manager_secret.db_password.secret_id
}
output "frontend_url" { value = google_cloud_run_v2_service.frontend.uri }
output "backend_url" { value = google_cloud_run_v2_service.backend.uri }
