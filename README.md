# Internal Developer Platform (IDP)

A complete Internal Developer Platform solution providing self-service capabilities for developers through Backstage, infrastructure management via Crossplane, GitOps with ArgoCD, and infrastructure provisioning with Terraform.

## 🏗️ Architecture

```
Self-service Portal (Backstage)
    ↓
CI/CD Templates (GitHub Actions / GitLab CI)
    ↓
Infra Modules (Terraform)
    ↓
Monitoring (Prometheus + Grafana)
```

## 🚀 Quick Start

### Prerequisites

- **Docker** installed (version 20.10+)
- **Docker Compose** installed (version 1.29+)
  - If not installed: `sudo apt-get install docker-compose` or `pip install docker-compose`
- **Git**
- **8GB+ RAM** available
- **Ports available**: 3000, 3001, 5432, 8080, 8081, 9090

### Step 1: Clone and Setup

```bash
# Navigate to the project directory
cd folder-29

# Copy environment variables (optional, defaults are set)
cp .env.example .env  # Edit .env with your credentials if needed
```

### Step 2: Start All Services

```bash
# Option 1: Use the setup script (recommended)
./setup.sh

# Option 2: Use Make
make setup
make start

# Option 3: Manual start
docker-compose up -d

# Check service status
docker-compose ps
# or
make status
```

### Step 3: Access Services

Once all services are running, access them at:

- **Backstage Portal**: http://localhost:3000
- **ArgoCD**: http://localhost:8081 (username: `admin`, password: `admin123`)
- **Prometheus**: http://localhost:9090
- **Grafana**: http://localhost:3001 (username: `admin`, password: `admin`)
- **Crossplane**: http://localhost:8080

### Step 4: Verify Services

```bash
# Check if all containers are running
docker-compose ps

# View logs
docker-compose logs -f

# Check specific service logs
docker-compose logs -f backstage
```

## 📦 Components

### 1. Backstage - Self-Service Portal

Backstage provides a unified developer portal where teams can:
- Discover services and APIs
- Create new projects from templates
- View documentation
- Manage software catalogs

**Configuration**: `backstage/app-config.yaml`

**Development**:
```bash
cd backstage
yarn install
yarn dev
```

### 2. Crossplane - Infrastructure Management

Crossplane enables infrastructure as code using Kubernetes APIs.

**Configuration**: `crossplane/config/`

**Setup**:
```bash
# Apply Crossplane provider
kubectl apply -f crossplane/config/provider-aws.yaml

# Configure provider
kubectl apply -f crossplane/config/provider-config.yaml
```

### 3. ArgoCD - GitOps Continuous Delivery

ArgoCD automatically syncs applications from Git repositories to Kubernetes clusters.

**Access**: http://localhost:8081

**Initial Setup**:
```bash
# Get admin password (if running in Kubernetes)
kubectl -n argocd get secret argocd-initial-admin-secret -o jsonpath="{.data.password}" | base64 -d
```

**Create Application**:
```bash
kubectl apply -f argocd/config/application-example.yaml
```

### 4. Terraform - Infrastructure Modules

Reusable Terraform modules for provisioning cloud infrastructure.

**Modules Available**:
- `modules/eks/` - Amazon EKS cluster
- `modules/s3/` - S3 bucket with best practices

**Usage Example**:
```bash
cd terraform/examples/eks-example
terraform init
terraform plan
terraform apply
```

### 5. CI/CD Templates

Pre-configured CI/CD pipeline templates:
- **GitHub Actions**: `.github/workflows/deploy.yml`
- **GitLab CI**: `.gitlab-ci.yml`

**Usage**: Copy templates to your repository and customize as needed.

### 6. Monitoring

- **Prometheus**: Metrics collection and alerting
- **Grafana**: Visualization dashboards

**Access**:
- Prometheus: http://localhost:9090
- Grafana: http://localhost:3001

## 🔧 Configuration

### Environment Variables

Key environment variables (set in `.env` or `docker-compose.yml`):

```bash
# Backstage
POSTGRES_HOST=postgres
POSTGRES_USER=backstage
POSTGRES_PASSWORD=backstage

# ArgoCD
ARGOCD_ADMIN_PASSWORD=admin123

# AWS (for Crossplane/Terraform)
AWS_ACCESS_KEY_ID=your_key
AWS_SECRET_ACCESS_KEY=your_secret
AWS_REGION=us-east-1

# GitHub (for Backstage integration)
GITHUB_TOKEN=your_token
```

### Backstage Configuration

Edit `backstage/app-config.yaml` to:
- Configure integrations (GitHub, GitLab, etc.)
- Set up authentication
- Customize catalog locations

### ArgoCD Configuration

Applications are defined in `argocd/config/`. Update repository URLs and paths to match your setup.

## 📚 Usage Guide

### For Developers

1. **Access Backstage**: Navigate to http://localhost:3000
2. **Browse Catalog**: View available services and components
3. **Create Project**: Use the "Create" button to scaffold new projects
4. **View Documentation**: Access TechDocs for service documentation

### For Platform Engineers

1. **Manage Infrastructure**: Use Terraform modules or Crossplane compositions
2. **Configure CI/CD**: Update templates in `cicd-templates/`
3. **Monitor Services**: Use Grafana dashboards for observability
4. **Manage Deployments**: Use ArgoCD UI for GitOps workflows

### Creating a New Service

1. **Scaffold Project** (via Backstage):
   - Go to Backstage → Create
   - Select a template
   - Fill in details
   - Generate project

2. **Add to Catalog**:
   - Create `catalog-info.yaml` in your repository
   - Register in Backstage catalog

3. **Set Up CI/CD**:
   - Copy CI/CD template to your repo
   - Configure deployment targets

4. **Deploy with ArgoCD**:
   - Create ArgoCD application
   - ArgoCD will sync from Git

## 🛠️ Troubleshooting

### Services Not Starting

```bash
# Check Docker resources
docker system df

# Restart services
docker-compose restart

# View detailed logs
docker-compose logs [service-name]
```

### Backstage Issues

```bash
# Rebuild Backstage
cd backstage
yarn install
yarn build

# Check database connection
docker-compose exec postgres psql -U backstage -d backstage_plugin_catalog
```

### Port Conflicts

If ports are already in use, modify `docker-compose.yml`:

```yaml
ports:
  - "3001:3000"  # Change first number to available port
```

### Database Issues

```bash
# Reset PostgreSQL database
docker-compose down -v
docker-compose up -d postgres
```

## 📖 Additional Resources

- [Backstage Documentation](https://backstage.io/docs)
- [Crossplane Documentation](https://crossplane.io/docs)
- [ArgoCD Documentation](https://argo-cd.readthedocs.io/)
- [Terraform Documentation](https://www.terraform.io/docs)

## 🧪 Testing

### Quick Test

```bash
# Run the test script
./test.sh

# Or use Make
make test
```

### Test Individual Components

```bash
# Test Backstage
cd backstage
yarn test

# Test Terraform modules
cd terraform/modules/eks
terraform validate
```

### Integration Testing

```bash
# Start all services
docker-compose up -d

# Wait for services to be ready
sleep 30

# Test endpoints
curl http://localhost:3000
curl http://localhost:8081
curl http://localhost:9090
curl http://localhost:3001
```

## 🔒 Security Notes

- **Default passwords**: Change all default passwords in production
- **Secrets management**: Use proper secret management (Vault, AWS Secrets Manager)
- **Network security**: Configure firewall rules appropriately
- **TLS/SSL**: Enable HTTPS in production environments

## 📝 Project Structure

```
folder-29/
├── backstage/              # Backstage application
│   ├── packages/
│   │   ├── app/           # Frontend application
│   │   └── backend/       # Backend services
│   └── app-config.yaml    # Backstage configuration
├── crossplane/            # Crossplane configurations
│   └── config/           # Provider and composition configs
├── argocd/                # ArgoCD configurations
│   └── config/           # Application definitions
├── terraform/             # Terraform modules
│   ├── modules/          # Reusable modules
│   └── examples/         # Usage examples
├── cicd-templates/        # CI/CD pipeline templates
│   ├── github-actions/
│   └── gitlab-ci/
├── monitoring/            # Monitoring setup
│   ├── prometheus/
│   └── grafana/
├── docker-compose.yml     # Service orchestration
└── README.md             # This file
```

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Test thoroughly
5. Submit a pull request

## 📄 License

This project is provided as-is for educational and development purposes.

## 🆘 Support

For issues and questions:
1. Check the troubleshooting section
2. Review component-specific READMEs
3. Check service logs: `docker-compose logs [service]`

## 🎯 Next Steps

After getting the platform running:

1. **Customize Backstage**: Add your organization's branding and plugins
2. **Configure Integrations**: Set up GitHub, GitLab, or other integrations
3. **Create Templates**: Build custom scaffolder templates for your stack
4. **Set Up Production**: Configure for production deployment
5. **Add Monitoring**: Customize Grafana dashboards for your needs

---

**Happy Coding! 🚀**

