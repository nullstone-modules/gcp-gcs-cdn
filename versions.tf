terraform {
  required_providers {
    ns = {
      source = "nullstone-io/ns"
    }
    google = {
      source  = "hashicorp/google"
      version = ">= 7.35.0"
    }
    google-beta= {
      source = "hashicorp/google-beta"
    }
    archive = {
      source = "hashicorp/archive"
    }
  }
}
