variable "app_metadata" {
  description = <<EOF
Nullstone automatically injects metadata from the app module into this module through this variable.
This variable is a reserved variable for capabilities.
EOF

  type    = map(string)
  default = {}
}

variable "post_app_metadata" {
  description = <<EOF
Nullstone automatically injects metadata from the app module into this module through this variable.
This variable injects specific metadata from the primary app infrastructure as a way to avoid cyclical dependencies.
This variable is a reserved variable for capabilities.
EOF

  type    = map(string)
  default = {}
}

locals {
  backend_id             = var.app_metadata["backend_id"]
  artifacts_key_template = var.app_metadata["artifacts_key_template"]
  gcs_bucket_name        = var.app_metadata["gcs_bucket_name"]
  deployer_email         = var.app_metadata["deployer_email"]
  default_document       = var.app_metadata["default_document"]
  notfound_document      = var.app_metadata["notfound_document"]
}

variable "clean_urls" {
  type    = bool
  default = false

  description = <<EOF
Enable this to use "clean URLs" in the browser by appending ".html" when serving content from the backend (i.e. GCS Bucket).
This will *NOT* add ".html" to requests that already have a file extension.
EOF
}

variable "post_quantum_key_exchange" {
  type        = string
  nullable    = false
  default     = ""
  description = <<EOF
Controls whether the HTTPS load balancer offers post-quantum key exchange (X25519MLKEM768) to clients that support it.
By default, this is not set and Google Cloud decides. Google Cloud has offered it since October 2026.
Set to `ENABLED` to always offer it, or `DEFERRED` to turn it off until October 2027.
EOF

  validation {
    condition     = contains(["", "DEFAULT", "ENABLED", "DEFERRED"], var.post_quantum_key_exchange)
    error_message = "post_quantum_key_exchange must be empty, DEFAULT, ENABLED, or DEFERRED."
  }
}
