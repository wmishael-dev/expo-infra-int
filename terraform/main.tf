terraform {
  required_version = "1.14.3"

  backend "gcs" {
    bucket = "expo-infra-interview-terraform-state"
    prefix = "infra-interview"
  }

  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 7.19.0"
    }
  }
}
