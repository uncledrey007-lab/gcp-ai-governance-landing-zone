# 🛡️ GCP Zero-Trust AI Governance & SecOps Landing Zone

[![DevSecOps CI](https://github.com/uncledrey007-lab/gcp-ai-governance-landing-zone/actions/workflows/terraform-ci.yml/badge.svg)](https://github.com/uncledrey007-lab/gcp-ai-governance-landing-zone/actions/workflows/terraform-ci.yml)
![License](https://shields.io)
![Region](https://shields.io)

Production-ready **Google Cloud Platform** Terraform modules enforcing Zero-Trust security, inline PII masking, and automated threat containment for enterprise AI agents.

![6-Stage Zero-Trust AI Architecture](assets/architecture.png)

## 📐 Architecture & Governance Docs
* **Design Rationale & Trade-offs**: [ADR-001: Zero-Trust AI Perimeter](docs/ADR-001-zero-trust-ai-perimeter.md)
* **Vulnerability Reporting**: [Security Policy](SECURITY.md)

## 📊 Well-Architected Pillar Scores
* **Security & Privacy**:  (VPC-SC, Cloud DLP, Workload Identity)
* **Operational Excellence**:  (Automated Terraform & Checkov CI)
* **Reliability**:  (Multi-zone GKE Autopilot)
* **Performance**:  (Edge Cloud Armor & Model Armor)
* **Cost & Sustainability**:  (Scale-to-zero & low-carbon `europe-north1`)

## 🚀 Quickstart
```bash
cd terraform
cp terraform.tfvars.example terraform.tfvars
terraform init && terraform plan
```

---
**Dare Clement Orungbe** | Portfolio: `uncledrey.com` | GitHub: `@uncledrey007-lab`
