# Platform Verification Checklist

Use this checklist to verify your IDP platform installation.

## ✅ Pre-Installation Checks

- [ ] Docker installed (`docker --version`)
- [ ] Docker Compose installed (`docker-compose --version`)
- [ ] At least 8GB RAM available
- [ ] Ports 3000, 3001, 5432, 8080, 8081, 9090 available
- [ ] 20GB+ disk space available

## ✅ File Structure Verification

```bash
# Check key files exist
ls -la docker-compose.yml
ls -la setup.sh
ls -la test.sh
ls -la Makefile
ls -la README.md
```

Expected files:
- [x] `docker-compose.yml` - Service orchestration
- [x] `setup.sh` - Setup script
- [x] `test.sh` - Test script
- [x] `Makefile` - Common commands
- [x] `README.md` - Main documentation
- [x] `QUICKSTART.md` - Quick start guide
- [x] `INSTALL.md` - Installation guide

## ✅ Component Verification

### Backstage
- [x] `backstage/app-config.yaml` exists
- [x] `backstage/package.json` exists
- [x] `backstage/public/index.html` exists

### Crossplane
- [x] `crossplane/config/provider-aws.yaml` exists
- [x] `crossplane/config/provider-config.yaml` exists
- [x] `crossplane/config/composition-example.yaml` exists

### ArgoCD
- [x] `argocd/config/application-example.yaml` exists
- [x] `argocd/config/app-of-apps.yaml` exists

### Terraform
- [x] `terraform/modules/eks/` exists
- [x] `terraform/modules/s3/` exists
- [x] `terraform/examples/eks-example/` exists

### CI/CD Templates
- [x] `cicd-templates/github-actions/deploy.yml` exists
- [x] `cicd-templates/gitlab-ci/.gitlab-ci.yml` exists

### Monitoring
- [x] `monitoring/prometheus/prometheus.yml` exists
- [x] `monitoring/prometheus/alert_rules.yml` exists
- [x] `monitoring/grafana/datasources/prometheus.yml` exists
- [x] `monitoring/grafana/dashboards/dashboard.json` exists

## ✅ Installation Verification

```bash
# Run setup
./setup.sh

# Check services started
docker-compose ps

# All services should show "Up" status
```

Expected services:
- [ ] `idp-backstage` - Up
- [ ] `idp-postgres` - Up
- [ ] `idp-argocd-server` - Up
- [ ] `idp-prometheus` - Up
- [ ] `idp-grafana` - Up
- [ ] `idp-crossplane` - Up

## ✅ Service Health Checks

```bash
# Run test script
./test.sh

# Or manually test endpoints
curl http://localhost:3000  # Backstage
curl http://localhost:8081  # ArgoCD
curl http://localhost:9090  # Prometheus
curl http://localhost:3001  # Grafana
```

Expected results:
- [ ] Backstage responds (200 OK)
- [ ] ArgoCD responds (200 OK or redirect)
- [ ] Prometheus responds (200 OK)
- [ ] Grafana responds (200 OK)

## ✅ Functionality Tests

### Backstage Portal
- [ ] Accessible at http://localhost:3000
- [ ] Shows IDP landing page
- [ ] Links to other services work

### ArgoCD
- [ ] Accessible at http://localhost:8081
- [ ] Can login (admin/admin123)
- [ ] UI loads correctly

### Prometheus
- [ ] Accessible at http://localhost:9090
- [ ] Targets page shows configured services
- [ ] Query interface works

### Grafana
- [ ] Accessible at http://localhost:3001
- [ ] Can login (admin/admin)
- [ ] Prometheus datasource configured
- [ ] Dashboards available

## ✅ Configuration Verification

### Docker Compose
```bash
# Validate configuration
docker-compose config
```
- [ ] No syntax errors
- [ ] All services defined
- [ ] Networks configured
- [ ] Volumes defined

### Environment Variables
- [ ] `.env` file created (optional)
- [ ] Default values work
- [ ] Can override in docker-compose.yml

## ✅ Documentation Verification

- [ ] README.md is comprehensive
- [ ] QUICKSTART.md has clear steps
- [ ] INSTALL.md has installation details
- [ ] Component READMEs exist
- [ ] Examples are documented

## 🎯 Success Criteria

Platform is ready when:
- ✅ All services start without errors
- ✅ All endpoints respond
- ✅ Documentation is complete
- ✅ Test script passes
- ✅ No port conflicts
- ✅ Logs show no critical errors

## 🐛 Troubleshooting

If verification fails:

1. **Check logs**: `docker-compose logs [service-name]`
2. **Check ports**: `sudo lsof -i :PORT`
3. **Check resources**: `docker system df`
4. **Restart services**: `docker-compose restart`
5. **Clean and rebuild**: `make clean && make start`

## 📊 Verification Report

After running all checks, document results:

```
Date: ___________
Platform Version: 1.0.0
Services Running: ___/6
Health Checks: ___/4
Configuration: ✅/❌
Documentation: ✅/❌

Overall Status: ✅ Ready / ❌ Issues Found
```

---

**Next Steps**: Once verified, proceed to customization and deployment!

