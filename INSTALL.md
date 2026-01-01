# Installation Guide

## System Requirements

- **OS**: Linux, macOS, or Windows (with WSL2)
- **RAM**: Minimum 8GB (16GB recommended)
- **Disk**: At least 20GB free space
- **CPU**: 4+ cores recommended

## Installing Prerequisites

### Docker Installation

#### Ubuntu/Debian
```bash
# Update package index
sudo apt-get update

# Install prerequisites
sudo apt-get install -y \
    ca-certificates \
    curl \
    gnupg \
    lsb-release

# Add Docker's official GPG key
sudo mkdir -p /etc/apt/keyrings
curl -fsSL https://download.docker.com/linux/ubuntu/gpg | sudo gpg --dearmor -o /etc/apt/keyrings/docker.gpg

# Set up repository
echo \
  "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.gpg] https://download.docker.com/linux/ubuntu \
  $(lsb_release -cs) stable" | sudo tee /etc/apt/sources.list.d/docker.list > /dev/null

# Install Docker
sudo apt-get update
sudo apt-get install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin

# Add user to docker group (to run without sudo)
sudo usermod -aG docker $USER
newgrp docker
```

#### macOS
```bash
# Install using Homebrew
brew install --cask docker

# Or download Docker Desktop from:
# https://www.docker.com/products/docker-desktop
```

#### Windows
1. Install WSL2: https://docs.microsoft.com/windows/wsl/install
2. Install Docker Desktop: https://www.docker.com/products/docker-desktop

### Docker Compose Installation

#### If not included with Docker
```bash
# Ubuntu/Debian
sudo apt-get install docker-compose

# Or using pip
pip install docker-compose

# Or download standalone
sudo curl -L "https://github.com/docker/compose/releases/latest/download/docker-compose-$(uname -s)-$(uname -m)" -o /usr/local/bin/docker-compose
sudo chmod +x /usr/local/bin/docker-compose
```

### Verify Installation

```bash
# Check Docker
docker --version

# Check Docker Compose
docker-compose --version
# or
docker compose version

# Test Docker
docker run hello-world
```

## Installing IDP Platform

### Step 1: Clone or Navigate to Project

```bash
cd /home/champ/site/folder-29
```

### Step 2: Run Setup

```bash
# Make setup script executable
chmod +x setup.sh

# Run setup
./setup.sh
```

### Step 3: Verify Installation

```bash
# Check services
./test.sh

# Or manually
docker-compose ps
```

## Troubleshooting Installation

### Docker Permission Denied

```bash
# Add user to docker group
sudo usermod -aG docker $USER
newgrp docker

# Or use sudo (not recommended)
sudo docker-compose up -d
```

### Port Already in Use

```bash
# Find process using port
sudo lsof -i :3000
sudo lsof -i :8081

# Kill process or change port in docker-compose.yml
```

### Insufficient Resources

```bash
# Check Docker resources
docker system df

# Clean up
docker system prune -a

# Increase Docker memory (Docker Desktop)
# Settings → Resources → Memory
```

### Network Issues

```bash
# Check Docker network
docker network ls

# Remove old networks
docker network prune

# Restart Docker
sudo systemctl restart docker
```

## Post-Installation

After successful installation:

1. **Access Services**: See [QUICKSTART.md](QUICKSTART.md)
2. **Configure**: See [README.md](README.md) configuration section
3. **Customize**: Update configurations for your environment

## Uninstallation

```bash
# Stop and remove containers
docker-compose down -v

# Remove images (optional)
docker rmi $(docker images -q)

# Remove volumes (optional)
docker volume prune
```

## Getting Help

- Check [README.md](README.md) for detailed documentation
- Review [QUICKSTART.md](QUICKSTART.md) for quick start guide
- Check service logs: `docker-compose logs [service-name]`

