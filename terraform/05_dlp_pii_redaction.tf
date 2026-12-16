resource "google_data_loss_prevention_inspect_template" "eu_pii_inspect" {
  parent       = "projects/${var.project_id}/locations/${var.region}"
  template_id  = "insp-eu-pii-prod"
  display_name = "EU GDPR Inline PII Inspection"

  inspect_config {
    info_types { name = "PERSON_NAME" }
    info_types { name = "EMAIL_ADDRESS" }
    info_types { name = "IBAN_CODE" }
    info_types { name = "FINLAND_NATIONAL_ID_NUMBER" }
    min_likelihood = "LIKELY"
  }
}

resource "google_data_loss_prevention_deidentify_template" "eu_pii_mask" {
  parent       = "projects/${var.project_id}/locations/${var.region}"
  template_id  = "deid-crypto-hash-prod"
  display_name = "Deterministic PII Redaction"

  deidentify_config {
    info_type_transformations {
      transformations {
        primitive_transformation {
          character_mask_config {
            masking_character = "*"
          }
        }
      }
    }
  }
}
