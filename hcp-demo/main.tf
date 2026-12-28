# new label added
terraform {
  cloud {
    organization = "kloud"
    workspaces {
      name    = "hcp-demo"
      project = "tf-mastery"
    }
  }
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = ">= 6.0"
    }
  }
}

variable "project_id" {
  type = string                     # set as a Terraform variable in the workspace
}

variable "region" {
  type    = string
  default = "us-central1"
}

provider "google" {
  project = var.project_id          # no credentials here: the workspace supplies them
  region  = var.region
}

resource "google_storage_bucket" "demo" {
  name                        = "${var.project_id}-hcp-demo"   # bucket names are global
  location                    = "US-CENTRAL1"
  uniform_bucket_level_access = true
  public_access_prevention    = "enforced"
  force_destroy               = true

  labels = {
    managed-by = "hcp-terraform"
    purpose = "exam-demo"
  }
}

output "bucket_url" {
  value = google_storage_bucket.demo.url
}