![DevSecOps CI](https://github.com/uncledrey007-lab/gcp-ai-governance-landing-zone/actions/workflows/terraform-ci.yml/badge.svg)

# GCP Zero-Trust AI Governance & SecOps Landing Zone

**Author:** Dare Clement, O. | MarTech, Cloud & Systems Architect ([LinkedIn](https://linkedin.com) · [Portfolio](https://uncledrey.com))  
**Primary Cloud:** Google Cloud Platform (GCP) | **Region:** `europe-north1` (Hamina, Finland)

![6-Stage Zero-Trust AI Architecture](https://github.com/uncledrey007-lab/gcp-ai-governance-landing-zone/raw/main/assets/architecture.png)

## 1. Business Outcomes & 3-Pillar Value Framework
* **Edge Identity & Prompt Scrubbing:** Identity-Aware Proxy (IAP), Cloud Armor WAF, and Model Armor block unauthorized access and prompt injections at Layer 7.
* **Cryptographic Perimeter:** VPC Service Controls (VPC-SC) and keyless GKE Workload Identity Federation prevent data exfiltration and static `.json` key sprawl.
* **Autonomous Containment (`<15s` MTTR):** Regional Cloud DLP masks PII in milliseconds under GDPR Privacy by Design while Security Command Center streams eBPF anomalies to Google SecOps SOAR.

## 2. Bottlenecks & Architectural Trade-Offs
* **Inline DLP vs. Inference Latency:** Accepted ~15–20ms inline Cloud DLP inspection latency per prompt to eliminate GDPR breach exposure on RAG and LLM inputs.
* **VPC-SC Egress Mapping vs. Velocity:** Upfront perimeter configuration prevents lateral data exfiltration across Vertex AI, BigQuery, and Cloud Storage.

## 3. Well-Architected Self-Assessment (Overall: 4.92 / 5.0)
* **Security & Privacy (5.0 / 5):** VPC-SC perimeter, keyless Workload Identity, inline Cloud DLP, and Model Armor.
* **Operational Excellence (5.0 / 5):** Automated Terraform IaC, Checkov security scanning, and standardized `Makefile`.
* **Reliability (4.9 / 5):** Multi-zone GKE Autopilot clusters with automated pod quarantine.
* **Performance Optimization (4.8 / 5):** Regional `europe-north1` co-location for low-latency DLP and LLM inference.
* **Cost & Sustainability (4.9 / 5):** Scale-to-zero serverless ingress and low-carbon energy in Hamina, Finland.

## 4. Quick-Start Deployment & Governance
* **Architectural Rationale:** Inspect [`docs/`](docs/) and [`SECURITY.md`](SECURITY.md) for perimeter threat models and vulnerability reporting.
* **Deploy Infrastructure:** Copy `terraform/terraform.tfvars.example` to `terraform/terraform.tfvars` and run `make validate && make plan`.
