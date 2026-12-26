# 🪐 Herta Station Homelab

A bare-metal home Kubernetes cluster managed declaratively via GitOps with Flux v2.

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

* **Kubernetes & GitOps**: [K3s](https://k3s.io/) managed with [Flux v2](https://fluxcd.io/) (4-tier dependency pipeline)
* **Networking & Security**: [Cilium](https://cilium.io/) (eBPF, `kube-proxy` replacement, L2 announcements, Ingress & Gateway API, NetworkPolicies, Hubble UI), [ExternalDNS](https://kubernetes-sigs.github.io/external-dns/), [Cloudflare Tunnel](https://developers.cloudflare.com/cloudflare-one/connections/connect-networks/), and [cert-manager](https://cert-manager.io/)
* **Databases & Backups**: [CloudNativePG](https://cloudnative-pg.io/) (dedicated per-app PostgreSQL clusters) with [Barman Cloud Plugin](https://cloudnative-pg.io/plugin-barman-cloud/) for WAL archiving and daily GCS backups
* **Secrets & Identity**: [External Secrets Operator](https://external-secrets.io/) (Google Cloud Secret Manager) and [ZITADEL](https://zitadel.com/) (SSO/OIDC)
* **Observability**: [OpenTelemetry](https://opentelemetry.io/) feeding [Mimir](https://grafana.com/oss/mimir/) (metrics), [Loki](https://grafana.com/oss/loki/) (logs), and [Tempo](https://grafana.com/oss/tempo/) (traces), with [Grafana](https://grafana.com/) dashboards and Unified Alerting
* **IaC & CI/CD**: [Terraform](https://www.terraform.io/) (GCP WIF, GCS state & backup buckets, Secret Manager, IAM) and GitHub Actions (`hk` validation, Terraform plan/apply, release-please)
* **Dev Tooling**: DevContainer + [`mise`](https://mise.jdx.dev/) (`kubectl`, `terraform`, `hk`, `taplo`, `yamlfmt`, `flux2`, `python`, `gcloud`, `hubble`)

---

## 📂 Repository Structure

```text
homelab/
├── .github/workflows/          # CI validation, GCP Terraform pipeline, release-please
├── .devcontainer/              # DevContainer definition
├── clusters/
│   └── herta/                  # Flux Kustomizations dependency chain
│       ├── flux-system/        # GitRepository & Flux components
│       ├── infrastructure.yaml # Controllers & cluster configs
│       ├── databases.yaml      # CNPG databases & Barman backups
│       └── apps.yaml           # User applications
├── infrastructure/
│   ├── controllers/            # Core Helm releases & DaemonSets (Cilium, CNPG, ESO, LGTM, OTel, etc.)
│   ├── configs/                # Cluster configs (Cilium L2 pools, ClusterSecretStore, OTel collectors)
│   └── iac/gcp/                # Terraform (GCS-backed bootstrap, infra buckets/secrets/IAM, modules)
├── databases/                  # Per-app CNPG clusters & GCS backups (linkding, zitadel, n8n, vaultwarden)
├── apps/
│   ├── base/                   # Environment-agnostic app manifests
│   └── herta/                  # Cluster overlays (Ingress/Gateway, ExternalSecrets, NetworkPolicies)
├── CHANGELOG.md                # Release history
├── hk.pkl                      # Git hook & linting rules
└── mise.toml                   # Pinned CLI tools & operational tasks
```

---

## 🚀 Active Workloads & Services

* **Dashboard — [Homepage](https://gethomepage.dev/)** (`https://homepage.homenir.com`): Cluster dashboard with live Kubernetes metrics, ZITADEL OIDC SSO, NetworkPolicies, hardened non-root container, and Cloudflare Tunnel ingress.
* **Identity & SSO — [ZITADEL](https://zitadel.com/)** (`https://auth.homenir.com`): Centralized OIDC/SSO provider backed by dedicated CNPG + GCS backups, exposed via Cloudflare Tunnel + Cilium Gateway API (`h2c`), with OTel tracing and NetworkPolicies.
* **Password Manager — [Vaultwarden](https://github.com/dani-garcia/vaultwarden)** (`https://vault.homenir.com`): Self-hosted password manager with ZITADEL OIDC SSO, dedicated CNPG + GCS backups, ESO secrets, NetworkPolicies, and Cloudflare Tunnel ingress.
* **Bookmarks — [Linkding](https://github.com/sissbruecker/linkding)** (`https://linkding.homenir.com`): Bookmark manager with ZITADEL OIDC SSO, dedicated CNPG + GCS backups, NetworkPolicies, and Cloudflare Tunnel ingress.
* **Workflow Automation — [n8n](https://n8n.io/)** (`https://n8n.homenir.com`): Automation platform backed by dedicated CNPG + GCS backups, ESO secrets, NetworkPolicies, and Cloudflare Tunnel ingress.
* **Home Automation — [Home Assistant](https://www.home-assistant.io/)** (`http://ha.homenir.com`): Smart home hub with host Bluetooth (`node-bluez` DaemonSet + D-Bus); LAN-only via Cilium Ingress + ExternalDNS.
* **Service Monitoring — [Uptime Kuma](https://uptime.kuma.pet/)** (`https://status.homenir.com`): Self-hosted uptime & status monitoring backed by SQLite PVC, ESO admin bootstrap, NetworkPolicies, and Cloudflare Tunnel ingress.
* **Observability — [Grafana](https://grafana.homenir.com) + LGTM Stack**: Unified metrics (Mimir), logs (Loki), traces (Tempo), declarative dashboards, and Unified Alerting; exposed via Cloudflare Tunnel with ZITADEL OIDC SSO.
* **Network Observability — [Hubble](https://github.com/cilium/hubble)**: eBPF flow inspection and service map UI.

---

## 🗺️ Planned Roadmap

* [ ] **Automated TLS & HTTPS**:
  * [ ] Configure `cert-manager` `ClusterIssuer` for automated Let's Encrypt / Cloudflare Origin certificates.
  * [ ] Enforce end-to-end HTTPS on Gateway and LAN Ingress endpoints.
* [ ] **Alert Notifications**:
  * [ ] Add Email / Telegram notification channels for Grafana Unified Alerting.

---

## 📦 DevContainer & DevPod

This repository includes a [DevContainer definition](.devcontainer/devcontainer.json) that provisions `ubuntu:26.04` with [`mise`](https://mise.jdx.dev/) and all pinned CLI tools from [`mise.toml`](mise.toml), mounts your host `~/.kube` directory, rewrites GitHub HTTPS remotes to SSH, and configures the `k=kubectl` shell alias.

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
