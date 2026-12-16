resource "google_access_context_manager_service_perimeter" "ai_perimeter" {
  parent = "accessPolicies/${var.access_policy_id}"
  name   = "accessPolicies/${var.access_policy_id}/servicePerimeters/perim_prod_ai_core"
  title  = "perim_prod_ai_core"

  status {
    resources = [
      "projects/${var.project_number}",
      "projects/${var.data_project_number}"
    ]
    restricted_services = [
      "aiplatform.googleapis.com",
      "bigquery.googleapis.com",
      "storage.googleapis.com"
    ]
    vpc_accessible_services {
      enable_restriction = true
      allowed_services   = ["aiplatform.googleapis.com", "bigquery.googleapis.com", "storage.googleapis.com"]
    }
  }
}
