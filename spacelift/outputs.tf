output "gcp_service_account_email" {
  description = "Service account the gcp stack runs as, granted roles by hand, see README"
  value       = spacelift_gcp_service_account.gcp.service_account_email
}
