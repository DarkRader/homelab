# 🪐 Herta Station Homelab

A bare-metal, high-availability home Kubernetes cluster managed 100% declaratively via GitOps with Flux v2.

---

## 🖥️ Cluster Architecture

The cluster runs **K3s** across three bare-metal nodes:

| Node | Role |
| :--- | :--- |
| **`lenovorader`** | Control-Plane |
| **`acerrader`** | Worker |
| **`mirader`** | Worker |

---

## 🛠️ Tech Stack

* **Kubernetes Distribution**: [K3s](https://k3s.io/) (Lightweight Kubernetes)
* **GitOps & Delivery**: [Flux v2](https://fluxcd.io/) (Kustomize + Helm Controller, 4-tier dependency pipeline)
* **CNI & Service Mesh**: [Cilium](https://cilium.io/) (v1.20, eBPF host routing, `kube-proxy` replacement, Hubble UI, L2 announcements)
* **Ingress, Gateway & Edge**: [Cilium Ingress & Gateway API](https://docs.cilium.io/en/stable/network/servicemesh/) (`h2c` HTTP/2 upstream support), [ExternalDNS](https://kubernetes-sigs.github.io/external-dns/), and [Cloudflare Tunnel](https://developers.cloudflare.com/cloudflare-one/connections/connect-networks/) (`cloudflared`)
* **TLS Management**: [cert-manager](https://cert-manager.io/) (controller deployed)
* **Database Engine & Backups**: [CloudNativePG (CNPG)](https://cloudnative-pg.io/) (dedicated per-app HA PostgreSQL clusters) with [Barman Cloud Plugin](https://cloudnative-pg.io/plugin-barman-cloud/) for continuous WAL archiving and daily scheduled backups to Google Cloud Storage (GCS)
* **Secrets Management**: [External Secrets Operator](https://external-secrets.io/) (ESO syncing secrets from Google Cloud Secret Manager)
* **Identity & Access Management (IAM)**: [ZITADEL](https://zitadel.com/) (Centralized SSO & OIDC provider)
* **Observability (LGTM + OpenTelemetry)**: [OpenTelemetry](https://opentelemetry.io/) Operator & Collectors (`otel-agent` DaemonSet + `otel-gateway` Deployment) feeding [Mimir](https://grafana.com/oss/mimir/) (metrics & trace `span_metrics`), [Loki](https://grafana.com/oss/loki/) (logs), and [Tempo](https://grafana.com/oss/tempo/) (traces), visualized in [Grafana](https://grafana.com/)
* **Infrastructure as Code & CI/CD**: [Terraform](https://www.terraform.io/) (GCP Workload Identity Federation, GCS state & backup buckets, Secret Manager secrets, backup IAM) and GitHub Actions (`hk` validation, Terraform plan/apply, release notes)
* **Local Developer Tooling**: DevContainer + [`mise-en-place`](https://mise.jdx.dev/) (pinned `kubectl`, `terraform`, `hk`, `taplo`, `yamlfmt`, `flux2`, `python`, `gcloud`, `hubble`)

---

## 📂 Repository Structure

```text
homelab/
├── .github/workflows/          # CI validation, GCP Terraform pipeline, release notes
├── .devcontainer/              # DevContainer definition
├── clusters/
│   └── herta/                  # Flux Kustomizations dependency chain
│       ├── flux-system/        # GitRepository & Flux components
│       ├── infrastructure.yaml # Controllers & cluster configs dependency chain
│       ├── databases.yaml      # Declarative CNPG databases & Barman backups pipeline
│       └── apps.yaml           # User applications pipeline
├── infrastructure/
│   ├── controllers/            # Helm releases & DaemonSets (Cilium, CNPG, Barman, ESO, Cert-Manager, ExternalDNS, Cloudflare Tunnel, Node-BlueZ, OTel, Grafana, Mimir, Loki, Tempo)
│   ├── configs/                # Shared cluster configs (Cilium L2 pools & policies, ClusterSecretStore, OTel Agent & Gateway)
│   └── iac/gcp/                # Terraform (WIF bootstrap, infra buckets/secrets/IAM, reusable modules)
├── databases/                  # Per-app HA CNPG clusters, roles, Barman ObjectStores & ScheduledBackups (linkding, zitadel, n8n)
├── apps/
│   ├── base/                   # Environment-agnostic app definitions
│   └── herta/                  # Cluster-specific overlays (Ingress, Gateway, configs, ExternalSecrets)
├── hk.pkl                      # Git hook & linting rules
└── mise.toml                   # Pinned CLI tools & operational tasks
```

---

## 🚀 Active Workloads & Services

* **Dashboard**: [Homepage](https://gethomepage.dev/) (`http://homepage.homenir.com`)
  * Custom Apple Liquid Glass UI aesthetic with live cluster metrics.
  * Exposed on LAN via Cilium Ingress (`192.168.18.195`) + ExternalDNS.
  * Hardened non-root security profile (`runAsUser: 1000`, dropped capabilities).
* **Identity & Access Management**: [ZITADEL](https://zitadel.com/) (`https://auth.homenir.com`)
  * Centralized Identity Provider (IdP) for homelab Single Sign-On (SSO) and OIDC (`ExternalSecure: true`).
  * Backed by a dedicated CloudNativePG HA PostgreSQL cluster with Barman Cloud GCS backups and automated schema bootstrapping.
  * Exposed via Cloudflare Tunnel -> **Cilium Gateway API** (`192.168.18.196`) with native HTTP/2 (`h2c`) upstream gRPC multiplexing.
  * Instrumented with OpenTelemetry distributed tracing (`zitadel` gRPC + `zitadel-login` HTTP) exported to Tempo and Mimir.
* **Bookmarks**: [Linkding](https://github.com/sissbruecker/linkding) (`https://linkding.homenir.com`)
  * Integrated with **ZITADEL OIDC** for single sign-on authentication.
  * Backed by a dedicated CNPG database (`linkding`) with daily GCS backups, ESO-managed secrets, and local-path PVC storage.
  * Exposed via Cloudflare Tunnel -> Cilium Ingress (`192.168.18.195`).
* **Workflow Automation**: [n8n](https://n8n.io/) (`https://n8n.homenir.com`)
  * Self-hosted workflow automation platform exposed via Cloudflare Tunnel -> Cilium Ingress (`192.168.18.195`).
  * Backed by a dedicated CNPG database (`n8n`) with daily GCS backups, ESO-managed encryption/database secrets, and local-path PVC storage.
* **Home Automation**: [Home Assistant](https://www.home-assistant.io/) (`http://ha.homenir.com`)
  * Containerized Home Assistant core with host Bluetooth integration via declarative `node-bluez` DaemonSet.
  * D-Bus socket sharing and unconfined AppArmor for direct hardware Bluetooth device tracking, exposed on LAN via Cilium Ingress (`192.168.18.195`) + ExternalDNS.
* **Observability & Dashboards**: [Grafana](https://grafana.homenir.com) + LGTM Stack (Mimir, Loki, Tempo) & OpenTelemetry
  * Exposed via Cloudflare Tunnel (`192.168.18.195`) with ZITADEL OIDC SSO (local login form disabled).
  * Unified metrics (Mimir), logs (Loki), traces (Tempo), and trace-derived `span_metrics` RED metrics with cross-signal trace-to-logs and trace-to-metrics correlation.
  * Declaratively provisioned dashboards: Cluster Overview, Node Hostmetrics, Workloads & Cloudflare Tunnel, Logs Overview, and Traces & ZITADEL.
  * Declarative Grafana Unified Alerting for Kubernetes workload/Deployment/StatefulSet health, container restarts, CNPG database replicas, and `ERROR+` application logs (currently viewable in Grafana UI; Email & Telegram notifications planned).
* **Network Observability**: [Hubble](https://github.com/cilium/hubble)
  * Deep eBPF-level flow inspection and real-time service map via Hubble UI.

---

## 🗺️ Planned Roadmap & Improvements

* [ ] **Automated TLS & Security**:
  * [ ] Configure `cert-manager` `ClusterIssuer` for automated Let's Encrypt / Cloudflare Origin TLS certificates.
  * [ ] Enforce HTTPS end-to-end on Gateway and LAN Ingress endpoints.
* [ ] **Observability & Apps**:
  * [ ] Deploy Uptime Kuma for service availability monitoring.
  * [ ] Deploy Vaultwarden for self-hosted password management.

---

## 📦 DevContainer & DevPod

This repository includes a [DevContainer definition](.devcontainer/devcontainer.json) that provisions `ubuntu:26.04` with [`mise`](https://mise.jdx.dev/) and all pinned CLI tools from [`mise.toml`](mise.toml), mounts your host `~/.kube` directory, and configures the `k=kubectl` shell alias.

### Prerequisites (on the host machine)

* [Docker](https://www.docker.com/) or [Podman](https://podman.io/) running locally
* [DevPod](https://devpod.sh/) CLI/App (or a DevContainer-compatible IDE)
* [Tailscale](https://tailscale.com/) connected on the host (for Kubernetes API access)
* `~/.kube/config` present on the host (ensure `~/.kube` exists before starting; it is bind-mounted to `/home/ubuntu/.kube`)

### Start on another machine (from GitHub)

```bash
# First time only: configure the provider (Docker or Podman)
devpod provider add docker
# Or with Podman:
devpod provider add docker -o DOCKER_PATH=podman

# Create/start the workspace directly from GitHub and open your IDE
devpod up https://github.com/DarkRader/homelab

# Or start in CLI-only mode and connect over SSH
devpod up https://github.com/DarkRader/homelab --ide none
devpod ssh homelab
```

> **Note for rootless Podman:** If you hit file-permission errors on `/home/ubuntu/.kube/config` (UID mismatch with `ubuntu` UID `1000`) or SELinux denials on Fedora/RHEL, configure `--userns=keep-id:uid=1000,gid=1000` (and/or `--security-opt label=disable`) via a host Podman wrapper pointed to by `DOCKER_PATH` rather than adding Podman-only flags to `devcontainer.json`.

### Start from a local clone

```bash
devpod up .

# CLI-only or rebuild after editing .devcontainer/devcontainer.json
devpod up . --ide none --recreate
devpod ssh homelab
```

Inside an interactive shell, `k` is aliased to `kubectl` (`k get nodes`). If you need local GCP access inside the container, run `gcloud auth application-default login`.

---

## 💻 Operations Quickstart

Manage tools, Flux operations, and validation hooks with [`mise`](https://mise.jdx.dev/):

```bash
# Install all pinned CLI tools (kubectl, terraform, hk, taplo, yamlfmt, flux2, python, gcloud, hubble)
mise install

# Check GitOps sync status or trigger immediate reconciliation
mise run flux:status
mise run flux:reconcile

# Validate GCP Terraform configuration
mise run terraform:validate
mise run terraform:plan

# Run local code hygiene and YAML/TOML validation hooks via hk
mise run hk:check
```
