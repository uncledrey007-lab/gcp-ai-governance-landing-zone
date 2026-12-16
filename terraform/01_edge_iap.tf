resource "google_iap_web_backend_service_iam_binding" "ai_gateway_iap" {
  project             = var.project_id
  web_backend_service = "be-ai-gateway-prod"
  role                = "roles/iap.httpsResourceAccessor"
  members             = ["group:ai-engineers@uncledrey.com"]

  condition {
    title       = "Require_Managed_Corporate_Device"
    description = "Enforce Chrome Enterprise Premium device posture"
    expression  = "'accessPolicies/${var.access_policy_id}/accessLevels/corp_managed_device' in request.auth.access_levels"
  }
}
