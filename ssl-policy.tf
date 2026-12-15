// Enforces TLS 1.2+ on the HTTPS proxy.
resource "google_compute_ssl_policy" "this" {
  // App modules lock the google provider, often to a version without post_quantum_key_exchange.
  // They do not lock google-beta, so this works regardless of the app module version.
  provider = google-beta

  name                      = local.resource_name
  min_tls_version           = "TLS_1_2"
  profile                   = "RESTRICTED"
  post_quantum_key_exchange = var.post_quantum_key_exchange == "" ? null : var.post_quantum_key_exchange
}
