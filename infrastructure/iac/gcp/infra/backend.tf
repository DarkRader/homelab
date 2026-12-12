terraform {

  backend "gcs" {
    bucket = "homelab-514120-tf-state"
    prefix = "gcp/infra"
  }

  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "8.12.0"
    }
    random = {
      source  = "hashicorp/random"
      version = "3.9.1"
    }
  }
}

provider "google" {
  project = "homelab-514120"
  region  = "europe-west3"
}
