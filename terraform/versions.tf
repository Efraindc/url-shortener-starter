terraform {
  required_version = ">= 1.11" # antes 1.9: se necesita para valores "write-only"

  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 6.0"
    }
    random = { # NUEVO: genera la contraseña de la base de datos
      source  = "hashicorp/random"
      version = "~> 3.7"
    }
  }

  backend "gcs" {
    bucket = "acortador-dani-2026-tfstate"
    prefix = "terraform/state"
  }
}

provider "google" {
  project = var.project_id
  region  = var.region
}