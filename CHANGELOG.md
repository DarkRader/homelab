# Changelog

## [1.0.0](https://github.com/DarkRader/homelab/compare/v0.0.1...v1.0.0) (2026-12-22)

Initial major release establishing the core homelab infrastructure, observability, automated backups, and the first set of self-hosted applications.


### ✨ New Features

* add devcontainer with mise ([552cea9](https://github.com/DarkRader/homelab/commit/552cea9211021b29c197cca4b7f00a4314bbc653))
* **apps:** add CiliumNetworkPolicies for n8n, linkding, and zitadel ([752c875](https://github.com/DarkRader/homelab/commit/752c875d34f2b6085bd999602f1a4bdacba4b8e3))
* **apps:** deploy Home Assistant with Cilium ingress on ha.homenir.com ([b6b625b](https://github.com/DarkRader/homelab/commit/b6b625b4fe3c9c191f4969c72f64b73c3f7595ae))
* **cert-manager:** add controller ([f89c04b](https://github.com/DarkRader/homelab/commit/f89c04bbc6b02b3119782a55f093f28544629491))
* **database:** deploy dedicated cnpg cluster for linkding ([11ca62f](https://github.com/DarkRader/homelab/commit/11ca62f2fc5bd3ce0c7636b44ddc1e2aafb37b08))
* **database:** deploy dedicated cnpg cluster for zitadel ([8a6cbe5](https://github.com/DarkRader/homelab/commit/8a6cbe5bdb9d0a516aa08fd37c09924ff1f2ca01))
* **database:** enable barman-cloud backup plugin and daily schedules for linkding and zitadel ([93de2a1](https://github.com/DarkRader/homelab/commit/93de2a163615fbf8b2931d86e6b7335c2fef3824))
* **grafana:** add cluster, node hostmetrics, and workloads/tunnel dashboards ([77c5120](https://github.com/DarkRader/homelab/commit/77c51205ec158e57ead548e18e1d9c9ed4d385e1))
* **grafana:** add declarative workload and log alert rules ([7132753](https://github.com/DarkRader/homelab/commit/7132753427b158bcf436c672f9c057ce5949d4fb))
* **herta:** bootstrap apps root and deploy homepage dashboard ([1ac50f7](https://github.com/DarkRader/homelab/commit/1ac50f70b3cc02976796e6e50855f6203772a31b))
* **infra:** activate cilium controller and l2 announcement pools in gitops ([9b4b581](https://github.com/DarkRader/homelab/commit/9b4b581be8da16bf6bb262e33eaa0e9fc51513fc))
* **infra:** add central cloudflare-tunnel controller on herta cluster ([b0df7c4](https://github.com/DarkRader/homelab/commit/b0df7c45a8aba533ccd39d0bac6f081c0f2d157a))
* **infra:** add cloudnative-pg operator and postgres cluster ([1f37f26](https://github.com/DarkRader/homelab/commit/1f37f26e9673cfeccc31fb509f00b24cc96e45ff))
* **infra:** add declarative node-bluez daemonset for host bluetooth ([92a391b](https://github.com/DarkRader/homelab/commit/92a391b6889100cad5ddad2b5cf8b0d78d53213a))
* **infra:** add external-dns controller for cloudflare on herta cluster ([06dbba7](https://github.com/DarkRader/homelab/commit/06dbba709bee303cfeb94d1912faa4c17c07a295))
* **infra:** add GCP Terraform GitHub Actions pipeline and smoke test ([#2](https://github.com/DarkRader/homelab/issues/2)) ([95f62ed](https://github.com/DarkRader/homelab/commit/95f62ed781009fca755cbabff81e5ad40dc65574))
* **infra:** add mimir metrics backend with local-path storage on herta ([54bfcc8](https://github.com/DarkRader/homelab/commit/54bfcc8bd35fc4c3f9c9264c9eaedd9906e16fd1))
* **infra:** add reusable GCS bucket module and per-app CNPG backup buckets ([#5](https://github.com/DarkRader/homelab/issues/5)) ([44ead78](https://github.com/DarkRader/homelab/commit/44ead789f67230c57fc7b99211036e569af5c8b6))
* **infra:** add shared monitoring namespace and grafana controller on herta ([dd9c665](https://github.com/DarkRader/homelab/commit/dd9c665162d515ba148a61fe8313b6441c9d8109))
* **infra:** bootstrap GCP Workload Identity Federation and Terraform state backend ([f8dcd91](https://github.com/DarkRader/homelab/commit/f8dcd91b03c143766466dd279fd23ad4c7521da3))
* **infra:** provision cnpg backup service account and store key in secret manager ([#6](https://github.com/DarkRader/homelab/issues/6)) ([d2c9412](https://github.com/DarkRader/homelab/commit/d2c9412fa210331d2e3394b7e519edc2c07799a6))
* **linkding:** configure postgres backend, storage, and gitops overlay ([f02ec5c](https://github.com/DarkRader/homelab/commit/f02ec5c3c168c25e3acd5f267ab7f5bb05f8faae))
* **mise:** add config and tools inside of it ([51d4d41](https://github.com/DarkRader/homelab/commit/51d4d417332cbae2136aed43b6a025759498f706))
* **n8n:** add application and database manifests ([c25c49d](https://github.com/DarkRader/homelab/commit/c25c49df04c8aced987748cf0feb2973473f4c44))
* **observability:** add loki log backend, otel filelog pipeline, and grafana logs dashboard ([1e42b81](https://github.com/DarkRader/homelab/commit/1e42b81ab1979eae29451e5d6486b6c312593f0a))
* **observability:** add tempo tracing backend and otel traces pipeline ([8fbf667](https://github.com/DarkRader/homelab/commit/8fbf6671677c93d6fe795034924249ab1620cb60))
* **observability:** deploy opentelemetry operator, collectors, and mimir otlp export ([ad7caf8](https://github.com/DarkRader/homelab/commit/ad7caf833608b1f55bce69f6e449d8e867dd3b46))
* **secrets:** add External Secrets Operator and GCP ClusterSecretStore ([0f0fca2](https://github.com/DarkRader/homelab/commit/0f0fca2e30227cc5acbdb6f84534ffa354f8a7b2))
* **terraform:** add secret module and import existing secrets to state ([#3](https://github.com/DarkRader/homelab/issues/3)) ([741099d](https://github.com/DarkRader/homelab/commit/741099d079bc4a844c6daebf75b0fcfbafb50de6))
* **vaultwarden:** enable app, database, and ZITADEL OIDC SSO ([b689065](https://github.com/DarkRader/homelab/commit/b6890657bdbfb787971d48d0ca9c2922f0078d48))
* **zitadel:** add in apps with helmrelease and cilium ingress ([e05a497](https://github.com/DarkRader/homelab/commit/e05a4972fc4b0896a49f246681fce87868dfbb94))


### 🧱 Updates & Improvements

* **cilium:** enable Gateway API with appProtocol support ([7808b75](https://github.com/DarkRader/homelab/commit/7808b759500a23c0b66b803e5ec0cacf6d3252cb))
* **devcontainer:** mount host kubeconfig, add k alias, and document DevPod setup ([fbb9857](https://github.com/DarkRader/homelab/commit/fbb985748a64e120d197c2389d6abc6e803e05bb))
* **grafana:** add zitadel sso ([e4ce8f5](https://github.com/DarkRader/homelab/commit/e4ce8f54259166975392d7f562d4f8317fcd9e48))
* **home-assistant:** enable host Bluetooth and D-Bus integration ([e1e6f42](https://github.com/DarkRader/homelab/commit/e1e6f42c73ba50195226280bafc1c21d7865e138))
* **homepage:** harden container securityContext with non-root profile ([1e88c5d](https://github.com/DarkRader/homelab/commit/1e88c5d5e7f130174e2bb8e1ca15cccd996c84b2))
* **iac:** migrate bootstrap Terraform state to GCS backend ([5f492d9](https://github.com/DarkRader/homelab/commit/5f492d9cee6bd71d8f1cef0cc03caa2159882e2d))
* **linkding:** configure oidc with zitadel ([23664c9](https://github.com/DarkRader/homelab/commit/23664c915757193ca811902f28e4c3e991e9fd32))
* **linkding:** migrate secrets to ExternalSecret ([d0f291a](https://github.com/DarkRader/homelab/commit/d0f291a8795e196250796d1536d09e9574bb35e5))
* **postgres:** decommission old shared postgres cluster and clean up manifests ([370b1ba](https://github.com/DarkRader/homelab/commit/370b1ba265ac02e628d3bc9d09184cebbd3409da))
* **terraform:** support secret version rotation and clean up completed imports ([#4](https://github.com/DarkRader/homelab/issues/4)) ([e8ad3e0](https://github.com/DarkRader/homelab/commit/e8ad3e08f231086546620dba3339fc0fcd34b35c))
* **zitadel:** migrate from Ingress to Gateway API ([0975ac6](https://github.com/DarkRader/homelab/commit/0975ac69d4f4e87bf71d34f49a9a64c57fd7e7e9))


### 🛠️ Fixes

* **apps:** use k8s NetworkPolicy for deny-all and allow zitadel HTTPS egress ([b6a61b0](https://github.com/DarkRader/homelab/commit/b6a61b0d199307d93797b3fa2c3d6af86d9b18cb))
* **cilium:** restrict native devices to physical ethernet and exclude tailscale ([80871d5](https://github.com/DarkRader/homelab/commit/80871d58530d21189ba327e555b1ad8f0c50da50))
* **infra:** grant bucketViewer to cnpg-backup SA for barman WAL check ([#8](https://github.com/DarkRader/homelab/issues/8)) ([29e75d5](https://github.com/DarkRader/homelab/commit/29e75d5472253d02ccc81edd7798bad7d490afe5))
* **infra:** restrict cilium l2 announcements to worker nodes ([ae097b9](https://github.com/DarkRader/homelab/commit/ae097b91560420ee251d46477d29e1b58f51c1a9))


### 🧹 Refactors

* **infra:** introduce herta overlay for controllers and configs ([34a53fc](https://github.com/DarkRader/homelab/commit/34a53fc9896c7d51dcfb3ed2d526cff1e2f257a9))
* use gitops monorepo best practise structure ([fceaf5d](https://github.com/DarkRader/homelab/commit/fceaf5d94c0b560f8c63f1bd4e2738aff4f6d3c9))


### 📝 Documentation

* add homelab architecture, active workloads, and roadmap to README ([599719d](https://github.com/DarkRader/homelab/commit/599719ded2e1a754cb2907724218f07fbacfacba))
* **readme:** document Grafana Unified Alerting setup ([7e973b9](https://github.com/DarkRader/homelab/commit/7e973b9907f04757d452ef7e782170ab77a04c84))


### 🧪 Tests & Quality

* **hooks:** migrate from pre-commit to hk ([28dfc48](https://github.com/DarkRader/homelab/commit/28dfc4876838e44d70d0a2e8a0b7cedf68f77805))


### ⚙️ DevOps & CI/CD

* add codebase validation workflow using mise and hk ([d5f48d8](https://github.com/DarkRader/homelab/commit/d5f48d8e8a6fc989fcc457bada85e26feab77602))
* **terraform:** use mise-action for terraform setup and drop required_version ([437ad89](https://github.com/DarkRader/homelab/commit/437ad896633501c004cfc8d4de9c30e2d5b0e76e))
