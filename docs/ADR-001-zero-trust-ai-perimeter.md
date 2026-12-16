# ADR-001: Zero-Trust AI Security Perimeter & Regional Data Residency
* **Status**: Accepted (2026)
* **Context**: Enterprise AI agents require strict isolation against prompt injection, static key leakage, and cross-border PII egress.
* **Decision**: Enforce Identity-Aware Proxy, Cloud Armor + Model Armor, VPC Service Controls, GKE Workload Identity, and regional Cloud DLP in `europe-north1`.
* **Trade-offs**: Adds ~15–20ms inline inspection latency in exchange for cryptographic egress protection and GDPR alignment.
