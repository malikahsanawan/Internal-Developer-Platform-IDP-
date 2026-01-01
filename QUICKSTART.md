# Quick Start Guide

## 🚀 Get Started in 3 Steps

### Step 1: Run Setup Script

```bash
./setup.sh
```

Or manually:

```bash
docker-compose up -d
```

### Step 2: Wait for Services

Wait about 30 seconds for all services to start, then check status:

```bash
docker-compose ps
```

### Step 3: Access Services

Open your browser and visit:

- **Backstage Portal**: http://localhost:3000
- **ArgoCD**: http://localhost:8081
- **Prometheus**: http://localhost:9090  
- **Grafana**: http://localhost:3001 (login: admin/admin)

## ✅ Verify Everything Works

```bash
# Check all services are running
make test

# Or manually
curl http://localhost:3000
curl http://localhost:8081
curl http://localhost:9090
curl http://localhost:3001
```

## 🛠️ Common Commands

```bash
# Start services
make start
# or
docker-compose up -d

# Stop services
make stop
# or
docker-compose down

# View logs
make logs
# or
docker-compose logs -f

# Restart a service
docker-compose restart [service-name]
```

## 🐛 Troubleshooting

**Ports already in use?**
- Change ports in `docker-compose.yml`

**Services not starting?**
- Check logs: `docker-compose logs [service-name]`
- Ensure Docker has enough resources (8GB+ RAM recommended)

**Need to reset everything?**
```bash
make clean
make start
```

## 📚 Next Steps

1. Read the full [README.md](README.md) for detailed documentation
2. Configure integrations in `backstage/app-config.yaml`
3. Set up your first ArgoCD application
4. Explore Terraform modules in `terraform/modules/`

---

**That's it! You're ready to use the IDP platform.** 🎉

