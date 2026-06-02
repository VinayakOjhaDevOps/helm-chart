# sample-project Helm Charts

A production-grade Helm chart suite for deploying a cloud-native microservices platform on Kubernetes using [Rancher Fleet](https://fleet.rancher.io/) for GitOps-driven multi-environment delivery.

## Repository Structure

```
helm-charts/
├── sample-pre-install/          # Prerequisites chart (secrets, infra services)
├── Post-Platform/               # Main application platform chart
├── environments/                # Per-environment value overlays
│   ├── dev/
│   ├── qa/
│   ├── stage/
│   ├── production/
│   ├── local/
│   ├── test/
│   ├── tuning/
│   ├── ml-testing/
│   └── load-testing/
└── README.md
```

---

## Charts

### 1. `sample-pre-install`

A prerequisite chart that must be deployed **before** the main platform. It provisions:

- **Kubernetes Secrets** — Docker registry credentials, database credentials, API keys, cloud storage credentials (all values set to `change-me` placeholders — update before deployment)
- **Infrastructure dependencies** via Bitnami charts:
  - MinIO (object storage) — standalone or distributed mode
  - MongoDB
  - PostgreSQL
  - Redis (with ReJSON module)
  - RabbitMQ
  - Prometheus
- **Observability stack** — Grafana, Grafana Loki, Grafana Tempo, OpenTelemetry Collector (DaemonSet)
- **Celery Flower** — task queue monitoring UI with ingress

Secret values are randomized on first install (via `randAlphaNum`) and preserved on subsequent upgrades using `lookup` — no manual password rotation needed.

### 2. `Post-Platform`

The main application chart that deploys all platform microservices. Key features:

- **`deploymentGroups`** pattern — define deployment groups (`api`, `pipeline`, `ui`, `ml`, `utility`) with shared config, then override per-component. Supports per-component image version, resource limits, env vars, secrets, config groups, and autoscaling config.
- **Database migration jobs** — runs DB migrations as Kubernetes Jobs on version change, with init/final status-updater jobs to gate deployment readiness
- **KEDA autoscaling** — `ScaledObject` resources per component, triggered by RabbitMQ queue depth, with configurable scale-to-zero
- **Workload Identity** — Azure AD Workload Identity integration via annotated `ServiceAccount` and OIDC issuer
- **ConfigGroups** — named `ConfigMap` groups injected as env vars or volume mounts into containers
- **CronJobs** — audit reporter, database dump, MongoDB backup, domain whitelisting, error reporter, monthly report processor, sanity checks
- **Multi-environment Fleet delivery** — `fleet.yaml` defines cluster selectors per environment; overlay YAMLs in `environments/` patch values per env

---

## Deployment Order

```bash
# 1. Deploy prerequisites
helm upgrade --install sample-pre-install ./sample-pre-install \
  -f ./environments/<env>/overlay.yaml \
  -n <namespace> --create-namespace

# 2. Update secrets with real values in the target namespace
# (credentials are seeded with random/placeholder values)

# 3. Deploy the main platform
helm upgrade --install sample-platform ./Post-Platform \
  -f ./environments/<env>/overlay.yaml \
  -n <namespace>
```

With Fleet (GitOps), deployments are driven automatically by `fleet.yaml` in each chart directory.

---

## Configuration

### Required secrets to update after `sample-pre-install`

| Secret | Keys |
|---|---|
| `regcreds` | `.dockerconfigjson` — Docker registry auth |
| `aws-creds` | `AWS_ACCESS_KEY_ID`, `AWS_SECRET_ACCESS_KEY`, `AWS_REGION_NAME` |
| `azure-creds` | `ACCOUNT_NAME`, `ACCOUNT_KEY`, `BACKUP_*` |
| `sample-project-postgres-secret` | Auto-generated — verify connection |
| `sample-project-minio-secret` | Auto-generated — verify connection |
| `sample-project-rabbitmq-secret` | Auto-generated — verify connection |
| `api-access` | `FLASK_APP_SECRET_KEY`, `EXTERNAL_API_SERVER_GARBAGE_CLEANER_API_KEY` |
| `webhook` | `WEBHOOK_SIGNATURE_SECRET_KEY`, `WEBHOOK_SIGNATURE_VALUE` |

### Key `Post-Platform` values

| Value | Description |
|---|---|
| `imageRegistry` | Your container registry (e.g. `docker.io/myorg`) |
| `version` | Global app version — used for all components unless overridden |
| `environment` | Environment label injected into pod labels |
| `deploymentGroups` | Map of deployment groups and their components |
| `autoscale.enabled` | Enable KEDA-based autoscaling globally |
| `workloadIdentity.enabled` | Enable Azure AD Workload Identity |
| `migration.enabled` | Run DB migrations on deploy |

---

## Tech Stack

- **Helm** v3 + **Rancher Fleet** (GitOps)
- **Kubernetes** (tested on AKS)
- **KEDA** for event-driven autoscaling (RabbitMQ triggers)
- **Azure Workload Identity** / OIDC
- **Bitnami** charts for infrastructure dependencies
- **OpenTelemetry** + Grafana Tempo + Loki for observability
- **MinIO** for S3-compatible object storage
- **PostgreSQL** + **MongoDB** + **Redis** + **RabbitMQ**

---

## Author

**Vinayak Ojha** — DevOps & Cloud Engineer  
[LinkedIn](https://www.linkedin.com/in/vinayakojhadevops/) · [CloudByVin](https://cloudbyvin.com)
