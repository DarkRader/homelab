# Changelog

## [1.2.0](https://github.com/DarkRader/homelab/compare/v1.1.0...v1.2.0) (2026-12-31)


### ✨ New Features

* **grafana:** configure Telegram alert notifications and GCP secrets ([#47](https://github.com/DarkRader/homelab/issues/47)) ([55da080](https://github.com/DarkRader/homelab/commit/55da0800fa924d99d10b7d7905f19cd4a79e6034))


### 🧱 Updates & Improvements

* **apps:** add resource limits and health probes to app deployments ([6dfda1c](https://github.com/DarkRader/homelab/commit/6dfda1c3af16c3b730ee4847dac4d30944635084))
* **deps:** update docker.n8n.io/n8nio/n8n docker tag to v3.8.4 ([#45](https://github.com/DarkRader/homelab/issues/45)) ([bde0647](https://github.com/DarkRader/homelab/commit/bde06470a3fde6251189e71bcd2588346634ea98))
* **deps:** update docker.n8n.io/n8nio/n8n docker tag to v3.8.5 ([#46](https://github.com/DarkRader/homelab/issues/46)) ([9692f0c](https://github.com/DarkRader/homelab/commit/9692f0cc674f660fa25b82779fe69d3787f3ad82))
* **deps:** update ghcr.io/home-assistant/home-assistant docker tag to v2026.12.4 ([#42](https://github.com/DarkRader/homelab/issues/42)) ([ec18949](https://github.com/DarkRader/homelab/commit/ec18949837423b058e6f6ffc27b91d6567d05e72))
* **deps:** update helm release mimir-distributed to v6.2.4 ([#44](https://github.com/DarkRader/homelab/issues/44)) ([074d988](https://github.com/DarkRader/homelab/commit/074d988e906b7e4dd53750861f5357c42b909b95))
* **deps:** update hk to v2.19.0 ([#40](https://github.com/DarkRader/homelab/issues/40)) ([3e91be1](https://github.com/DarkRader/homelab/commit/3e91be1c7276edc8dc62c73b093f54c0445240f2))
* **deps:** update jdx/mise-action action to v5.7.1 ([#41](https://github.com/DarkRader/homelab/issues/41)) ([cca0aab](https://github.com/DarkRader/homelab/commit/cca0aab38227211c58e4a83b5ef2d1e9cabfa2b9))
* **deps:** update jdx/mise-action action to v5.8.0 ([#43](https://github.com/DarkRader/homelab/issues/43)) ([4bd38bb](https://github.com/DarkRader/homelab/commit/4bd38bb32af3d1b79e7e506d07325945bcf0a3b6))
* **external-dns:** restrict DNS management to annotated Ingresses ([1878100](https://github.com/DarkRader/homelab/commit/1878100f87852a756ffe60f287e103ded702be8f))
* **grafana:** add custom HTML notification template for Telegram alerts ([2d7da26](https://github.com/DarkRader/homelab/commit/2d7da2629efaa165abc3d779035c9ac84a78b42d))
* **homepage:** standardize YAML formatting and fix settings layout config ([570dd13](https://github.com/DarkRader/homelab/commit/570dd13de02865e52a2212294d66c23dc3db09d9))
* **renovate:** group hk, flux, and terraform updates into single PRs ([3d0399b](https://github.com/DarkRader/homelab/commit/3d0399bb10503defce7fbf44c265f46d306f37d9))
* update Renovate priorities, rename external-secrets repo file, and clean node-bluez comment ([044f3ae](https://github.com/DarkRader/homelab/commit/044f3ae6f1bbf830b5de46637056df9b2f31db6c))


### 🛠️ Fixes

* **grafana:** provision Telegram contact point via ExternalSecret template ([fa99773](https://github.com/DarkRader/homelab/commit/fa99773bee2fb4886978ec1c2789b0beeefa89db))
* **grafana:** use plain define/end tags for Telegram notification template ([c31005d](https://github.com/DarkRader/homelab/commit/c31005d38c3895cfbc80c0253814abf4fb650548))


### 📝 Documentation

* update README for Uptime Kuma and Homepage OIDC and fix Vaultwarden typo ([62bf1ef](https://github.com/DarkRader/homelab/commit/62bf1ef44a41b456a01eba5467bfeda063685944))

## [1.1.0](https://github.com/DarkRader/homelab/compare/v1.0.0...v1.1.0) (2026-12-25)


### ✨ New Features

* **homepage:** enable ZITADEL OIDC SSO, HTTPS tunnel, and NetworkPolicies ([#23](https://github.com/DarkRader/homelab/issues/23)) ([13c6f6e](https://github.com/DarkRader/homelab/commit/13c6f6e509ba7949c044c99a0b62093b43893b46))
* **uptime-kuma:** deploy Uptime Kuma monitoring app ([16bdd38](https://github.com/DarkRader/homelab/commit/16bdd38a344dc1cc3eb741eca2a78cb26107b45d))


### 🧱 Updates & Improvements

* **deps:** update cloudflare/cloudflared docker tag to v2026.12.2 ([#26](https://github.com/DarkRader/homelab/issues/26)) ([7463703](https://github.com/DarkRader/homelab/commit/7463703930d83420bd1298a00eb3611e819fa0e7))
* **deps:** update dependency aqua:cilium/hubble to v1.20.6 ([#24](https://github.com/DarkRader/homelab/issues/24)) ([d21d46a](https://github.com/DarkRader/homelab/commit/d21d46a04e3a31b761bd59805c4c1d754233996b))
* **deps:** update dependency jdx/hk to v2.18.0 ([#37](https://github.com/DarkRader/homelab/issues/37)) ([ceb908d](https://github.com/DarkRader/homelab/commit/ceb908db954f89d64272d7622b162fac4ee4b364))
* **deps:** update docker.n8n.io/n8nio/n8n docker tag to v3.8.2 ([#27](https://github.com/DarkRader/homelab/issues/27)) ([9e52e28](https://github.com/DarkRader/homelab/commit/9e52e2895439dfd9511ed95dc11b0ca30e522195))
* **deps:** update ghcr.io/gethomepage/homepage docker tag to v2.11.0 ([#28](https://github.com/DarkRader/homelab/issues/28)) ([318e6ec](https://github.com/DarkRader/homelab/commit/318e6ecb55f8cd176ee13f6a9e99bb947573aaf7))
* **deps:** update helm release cert-manager to v1.22.0 ([#31](https://github.com/DarkRader/homelab/issues/31)) ([3820fd9](https://github.com/DarkRader/homelab/commit/3820fd9be6f0dd2f17bbdd1d682e866dcdc1867b))
* **deps:** update helm release cilium to v1.20.6 ([#25](https://github.com/DarkRader/homelab/issues/25)) ([c9cf19b](https://github.com/DarkRader/homelab/commit/c9cf19b2779db64b27be9d01bd2d6abb5e9249b0))
* **deps:** update helm release cloudnative-pg to v0.30.0 ([#32](https://github.com/DarkRader/homelab/issues/32)) ([4ab600e](https://github.com/DarkRader/homelab/commit/4ab600e56660e3587c7b1247a0dc498dcaaddeaa))
* **deps:** update helm release external-secrets to v2.15.0 ([#33](https://github.com/DarkRader/homelab/issues/33)) ([9e3581f](https://github.com/DarkRader/homelab/commit/9e3581fd3dc97d7a3425590b25f99a753f324884))
* **deps:** update helm release external-secrets to v3 ([#36](https://github.com/DarkRader/homelab/issues/36)) ([b1fd1c1](https://github.com/DarkRader/homelab/commit/b1fd1c13775e1317a45ca5a8508e6bea89e36f4e))
* **deps:** update helm release loki to v7.8.0 ([#34](https://github.com/DarkRader/homelab/issues/34)) ([12fe05a](https://github.com/DarkRader/homelab/commit/12fe05a3a9fc8b7f1c7248c840a540caba22c97f))
* **deps:** update helm release opentelemetry-operator to v0.132.0 ([#35](https://github.com/DarkRader/homelab/issues/35)) ([17f5a89](https://github.com/DarkRader/homelab/commit/17f5a8968aa1a474752bf797ab33257b89e463b2))
* **deps:** update jdx/mise-action action to v5.7.0 ([#15](https://github.com/DarkRader/homelab/issues/15)) ([ee882d7](https://github.com/DarkRader/homelab/commit/ee882d748ea68b49873400e8e2f3f331a56aa2e7))
* **deps:** update ubuntu docker tag to v26 ([#30](https://github.com/DarkRader/homelab/issues/30)) ([52daecf](https://github.com/DarkRader/homelab/commit/52daecfa2870e49d6133be3da876929f1df2df21))
* **deps:** update vaultwarden/server docker tag to v1.38.0 ([#29](https://github.com/DarkRader/homelab/issues/29)) ([7485161](https://github.com/DarkRader/homelab/commit/7485161ab7970998e2135073e32de9028f27eadd))
* **home-assistant:** update version ([e02b359](https://github.com/DarkRader/homelab/commit/e02b35965159ac8ce9f4650fd5b26125d18daa84))
* **homepage:** update Uptime Kuma link ([4605ae1](https://github.com/DarkRader/homelab/commit/4605ae112d1582d01ce96c27989fb146f717f2cb))
* **iac:** add GCP admin password secret for uptime-kuma ([#22](https://github.com/DarkRader/homelab/issues/22)) ([727f650](https://github.com/DarkRader/homelab/commit/727f650f5d39da370ba5b5a2b8155e6e0368c861))
* **k8s:** enable Flux CRD upgrades, Recreate strategy for PVC apps, and zitadel repo namespace ([d6a0991](https://github.com/DarkRader/homelab/commit/d6a0991a57a9c41499c3a8a952147469d076648a))
* **renovate:** enable Kubernetes, Flux HelmRelease, and hk.pkl dependency tracking ([5673218](https://github.com/DarkRader/homelab/commit/56732186489483901bc38770d8762e6e3dae2d57))


### 🛠️ Fixes

* **renovate:** fix hk.pkl custom regex replacement template ([f798cbf](https://github.com/DarkRader/homelab/commit/f798cbfd92fa6d23bfd74a8f7a017bea8a54ff03))


### 📝 Documentation

* **readme:** update current services, trim descriptions, and clean up roadmap ([efbd932](https://github.com/DarkRader/homelab/commit/efbd932010526eac451d203d42d7c013b2dd3b95))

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
