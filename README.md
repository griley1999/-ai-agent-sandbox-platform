# Ephemeral AI Coding Agent Sandbox Platform

A cloud-native reference architecture demonstrating how to provision, isolate, scan, and tear down short-lived Kubernetes environments for AI-powered coding agents.

## Architecture & Stack
- **Container & Security Hardening (`app/`):** Alpine Python image running as a non-root user (`UID 100`), `readOnlyRootFilesystem`, dropped Linux capabilities, and disabled service account token mounting.
- **Kubernetes & Helm (`helm/agent-sandbox/`):** Parameterized Helm chart provisioning isolated namespaces, scoped `Secrets`, resource limits, liveness probes, and Zero-Trust `NetworkPolicies` blocking unauthorized egress traffic.
- **Infrastructure as Code (`terraform/` & `ansible/`):** Terraform definitions for namespace provisioning and `ResourceQuotas`; Ansible playbooks for Linux worker node hardening.
- **DevSecOps CI/CD (`github/workflows/`):** Automated GitHub Actions workflow gating container builds with Trivy CVE scanning (`CRITICAL`/`HIGH`) and Helm linting.
- **Lifecycle Automation (`scripts/`):** Bash cleanup script for tearing down completed ephemeral sandbox namespaces.
