terraform {
  required_providers {
    ns = {
      source = "nullstone-io/ns"
    }
    google = {
      source = "hashicorp/google"
    }
    google-beta = {
      source  = "hashicorp/google-beta"
      version = ">= 7.35.0"
    }
    archive = {
      source = "hashicorp/archive"
    }
  }
}
