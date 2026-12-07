locals {
  evaluador = "user:vdrestrepot@unal.edu.co"
}

resource "google_project_iam_member" "evaluador_viewer" {
  project = var.project_id
  role    = "roles/viewer"
  member  = local.evaluador

  depends_on = [google_project_service.apis]
}

resource "google_project_iam_member" "evaluador_deleter" {
  project = var.project_id
  role    = "roles/resourcemanager.projectDeleter"
  member  = local.evaluador

  depends_on = [google_project_service.apis]
}