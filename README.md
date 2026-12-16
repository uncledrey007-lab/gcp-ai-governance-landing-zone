# 🛡️ GCP Zero-Trust AI Governance & SecOps Landing Zone

An enterprise-grade, production-ready **Google Cloud Platform (GCP)** Terraform architecture designed to enforce Zero-Trust security, inline PII protection, and automated threat quarantine for AI agents and Vertex AI workloads.

![Zero-Trust Enterprise AI Governance & SecOps Architecture](assets/architecture.png)

---

## 🏗️ 6-Stage Security Architecture Pipeline

1. **Stage 01 — Zero-Trust Edge Access**: Identity-Aware Proxy (IAP) + Chrome Enterprise Premium device posture enforcement.
2. **Stage 02 — WAF & Prompt Threat Filtering**: Global External ALB + Cloud Armor WAF + Model Armor prompt injection sanitization.
3. **Stage 03 — Isolated AI Perimeter**: VPC Service Controls (VPC-SC) cryptographic perimeter around Vertex AI, BigQuery, and Cloud Storage.
4. **Stage 04 — Keyless Workload Authentication**: Private GKE Autopilot clusters using Workload Identity Federation (zero static `.json` keys).
5. **Stage 05 — Inline PII Redaction**: Regional Sensitive Data Protection (Cloud DLP) templates for real-time GDPR pseudonymization.
6. **Stage 06 — Automated Threat Quarantine**: Security Command Center (SCC) Premium streaming critical eBPF/AI-SPM findings to Google SecOps SOAR.

---

## 📂 Repository Structure

```text
├── README.md
├── assets/
│   └── architecture.png
└── terraform/
    ├── versions.tf
    ├── variables.tf
    ├── 01_edge_iap.tf
    ├── 02_waf_cloud_armor.tf
    ├── 03_vpc_service_controls.tf
    ├── 04_gke_workload_identity.tf
    ├── 05_dlp_pii_redaction.tf
    └── 06_scc_secops_quarantine.tf
```

---

## 🚀 Quickstart

```bash
cd terraform
terraform init
terraform plan \
  -var="project_id=YOUR_PROJECT_ID" \
  -var="project_number=YOUR_PROJECT_NUMBER" \
  -var="data_project_number=YOUR_DATA_PROJECT_NUMBER" \
  -var="org_id=YOUR_ORG_ID" \
  -var="access_policy_id=YOUR_ACCESS_POLICY_ID"
```

---

## 👤 Author

**Dare Clement Orungbe** — *Enterprise Systems & Cloud Architect*  
🌐 Portfolio: [uncledrey.com](https://uncledrey.com) | 🐙 GitHub: [@uncledrey007-lab](https://github.com)
