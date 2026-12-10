# --- Sufijo aleatorio para el nombre de la instancia ---
resource "random_id" "db_suffix" {
  byte_length = 2
}

# --- La instancia de PostgreSQL ---
resource "google_sql_database_instance" "db" {
  name                = "acortador-db-${random_id.db_suffix.hex}"
  database_version    = "POSTGRES_15"
  region              = var.region
  deletion_protection = false

  settings {
    tier              = "db-f1-micro"
    edition           = "ENTERPRISE"
    availability_type = "ZONAL"
    disk_size         = 10

    backup_configuration {
      enabled = false
    }

    ip_configuration {
      ipv4_enabled = true
    }
  }

  depends_on = [google_project_service.apis]
}

# --- La base de datos y el usuario que usa el backend ---
resource "google_sql_database" "shortener" {
  name     = "shortener"
  instance = google_sql_database_instance.db.name
}

ephemeral "random_password" "db" {
  length  = 24
  special = false
}

resource "google_sql_user" "shortener" {
  name     = "shortener"
  instance = google_sql_database_instance.db.name

  password_wo         = ephemeral.random_password.db.result
  password_wo_version = 2
}

# --- La contraseña guardada en Secret Manager ---
resource "google_secret_manager_secret" "db_password" {
  secret_id = "db-password"

  replication {
    auto {}
  }

  depends_on = [google_project_service.apis]
}

resource "google_secret_manager_secret_version" "db_password" {
  secret = google_secret_manager_secret.db_password.id

  secret_data_wo         = ephemeral.random_password.db.result
  secret_data_wo_version = 2
}