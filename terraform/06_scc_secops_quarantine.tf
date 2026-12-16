resource "google_pubsub_topic" "scc_alerts" {
  name = "topic-scc-high-severity-alerts"
}

resource "google_scc_notification_config" "critical_ai_findings" {
  config_id    = "scc-critical-ai-quarantine"
  organization = var.org_id
  description  = "Stream CRITICAL AI & Container threats to Google SecOps SOAR"
  pubsub_topic = google_pubsub_topic.scc_alerts.id

  streaming_config {
    filter = "state=\"ACTIVE\" AND (severity=\"CRITICAL\" OR category=\"Privilege Escalation\" OR category=\"Malicious Script Executed\")"
  }
}
