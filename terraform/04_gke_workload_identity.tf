resource "google_container_cluster" "ai_autopilot" {
  name             = "gke-ai-agents-eu-north1"
  project          = var.project_id
  location         = var.region
  enable_autopilot = true

  ip_allocation_policy {}

  private_cluster_config {
    enable_private_nodes    = true
    enable_private_endpoint = true
    master_ipv4_cidr_block  = "172.16.0.0/28"
  }
}

resource "google_project_iam_member" "ksa_vertex_user" {
  project = var.project_id
  role    = "roles/aiplatform.user"
  member  = "principal://iam.googleapis.com/projects/${var.project_number}/locations/global/workloadIdentityPools/${var.project_id}.svc.id.goog/subject/ns/ai-agents/sa/ksa-rag-worker"
}
