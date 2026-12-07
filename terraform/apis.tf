locals {
  apis = [
    "run.googleapis.com",                  # Cloud Run (frontend y backend)
    "sqladmin.googleapis.com",             # Cloud SQL (PostgreSQL)
    "artifactregistry.googleapis.com",     # Artifact Registry (imágenes Docker)
    "secretmanager.googleapis.com",        # Secret Manager (secretos)
    "cloudbuild.googleapis.com",           # Cloud Build (construir imágenes sin Docker local)
    "iam.googleapis.com",                  # Cuentas de servicio y permisos
    "cloudresourcemanager.googleapis.com", # Permisos a nivel de proyecto (evaluador)
  ]
}

resource "google_project_service" "apis" {
  for_each = toset(local.apis)

  service            = each.value
  disable_on_destroy = false
}
