# Project Structure

Complete file structure of the Internal Developer Platform (IDP).

```
folder-29/
├── README.md                    # Main documentation
├── QUICKSTART.md               # Quick start guide
├── INSTALL.md                  # Installation instructions
├── PROJECT_STRUCTURE.md        # This file
├── Makefile                    # Make commands for common tasks
├── setup.sh                    # Automated setup script
├── test.sh                     # Testing script
├── docker-compose.yml          # Docker Compose configuration
├── .gitignore                  # Git ignore rules
├── .dockerignore              # Docker ignore rules
│
├── backstage/                  # Backstage Self-Service Portal
│   ├── package.json           # Node.js dependencies
│   ├── tsconfig.json          # TypeScript configuration
│   ├── app-config.yaml        # Backstage configuration
│   ├── Dockerfile            # Docker build file
│   ├── nginx.conf            # Nginx configuration
│   ├── yarn.lock             # Yarn lock file
│   ├── public/                # Static files
│   │   └── index.html       # Landing page
│   └── packages/            # Backstage packages
│       ├── app/             # Frontend application
│       │   ├── package.json
│       │   ├── tsconfig.json
│       │   └── src/
│       │       ├── App.tsx
│       │       ├── index.tsx
│       │       ├── apis.ts
│       │       └── components/
│       │           ├── Root.tsx
│       │           ├── LogoFull.tsx
│       │           ├── LogoIcon.tsx
│       │           ├── catalog/
│       │           │   └── EntityPage.tsx
│       │           └── search/
│       │               └── SearchPage.tsx
│       └── backend/         # Backend services
│           ├── package.json
│           ├── tsconfig.json
│           └── src/
│               └── index.ts
│
├── crossplane/               # Crossplane Infrastructure Management
│   ├── README.md
│   └── config/
│       ├── provider-aws.yaml        # AWS provider configuration
│       ├── provider-config.yaml    # Provider credentials
│       └── composition-example.yaml # Example composition
│
├── argocd/                   # ArgoCD GitOps
│   ├── README.md
│   └── config/
│       ├── application-example.yaml # Example application
│       └── app-of-apps.yaml        # App of apps pattern
│
├── terraform/                # Terraform Infrastructure Modules
│   ├── README.md
│   ├── modules/             # Reusable modules
│   │   ├── eks/            # EKS cluster module
│   │   │   ├── main.tf
│   │   │   ├── variables.tf
│   │   │   └── outputs.tf
│   │   └── s3/             # S3 bucket module
│   │       ├── main.tf
│   │       ├── variables.tf
│   │       └── outputs.tf
│   └── examples/           # Usage examples
│       └── eks-example/
│           ├── main.tf
│           └── variables.tf
│
├── cicd-templates/          # CI/CD Pipeline Templates
│   ├── README.md
│   ├── github-actions/
│   │   └── deploy.yml      # GitHub Actions workflow
│   └── gitlab-ci/
│       └── .gitlab-ci.yml  # GitLab CI configuration
│
└── monitoring/              # Monitoring Setup
    ├── README.md
    ├── prometheus/
    │   ├── prometheus.yml   # Prometheus configuration
    │   └── alert_rules.yml # Alert rules
    └── grafana/
        ├── datasources/
        │   └── prometheus.yml # Prometheus datasource
        └── dashboards/
            ├── dashboard.json          # Dashboard definition
            └── dashboard-provider.yml  # Dashboard provider
```

## Key Files

### Configuration Files
- `docker-compose.yml`: Orchestrates all services
- `backstage/app-config.yaml`: Backstage portal configuration
- `monitoring/prometheus/prometheus.yml`: Prometheus metrics collection

### Scripts
- `setup.sh`: Automated setup and installation
- `test.sh`: Service health checks and validation
- `Makefile`: Common commands (start, stop, logs, etc.)

### Documentation
- `README.md`: Complete platform documentation
- `QUICKSTART.md`: Quick start guide for beginners
- `INSTALL.md`: Detailed installation instructions

## Service Ports

| Service | Port | URL |
|---------|------|-----|
| Backstage | 3000 | http://localhost:3000 |
| ArgoCD | 8081 | http://localhost:8081 |
| Prometheus | 9090 | http://localhost:9090 |
| Grafana | 3001 | http://localhost:3001 |
| Crossplane | 8080 | http://localhost:8080 |
| PostgreSQL | 5432 | localhost:5432 |

## Component Responsibilities

### Backstage
- Self-service developer portal
- Service catalog management
- Project scaffolding
- Documentation hosting

### Crossplane
- Infrastructure as Code via Kubernetes APIs
- Cloud resource management
- Provider configurations

### ArgoCD
- GitOps continuous delivery
- Application synchronization
- Multi-cluster deployments

### Terraform
- Infrastructure provisioning modules
- Reusable infrastructure patterns
- Cloud resource templates

### CI/CD Templates
- Pre-configured pipelines
- GitHub Actions workflows
- GitLab CI configurations

### Monitoring
- Metrics collection (Prometheus)
- Visualization (Grafana)
- Alerting rules

## Next Steps

1. Review `README.md` for complete documentation
2. Follow `QUICKSTART.md` to get started
3. Customize configurations for your environment
4. Add your own services and applications

