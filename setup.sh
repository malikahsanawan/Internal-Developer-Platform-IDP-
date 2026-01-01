#!/bin/bash

set -e

echo "🚀 Setting up Internal Developer Platform (IDP)"
echo "================================================"

# Check prerequisites
echo "📋 Checking prerequisites..."

if ! command -v docker &> /dev/null; then
    echo "❌ Docker is not installed. Please install Docker first."
    exit 1
fi

if ! docker compose version &> /dev/null && ! command -v docker-compose &> /dev/null; then
    echo "❌ Docker Compose is not installed. Please install Docker Compose first."
    exit 1
fi

echo "✅ Prerequisites check passed"

# Create .env file if it doesn't exist
if [ ! -f .env ]; then
    echo "📝 Creating .env file..."
    cat > .env << EOF
# Backstage Configuration
POSTGRES_HOST=postgres
POSTGRES_PORT=5432
POSTGRES_USER=backstage
POSTGRES_PASSWORD=backstage
POSTGRES_DB=backstage_plugin_catalog

# ArgoCD Configuration
ARGOCD_ADMIN_PASSWORD=admin123

# Monitoring
GRAFANA_USER=admin
GRAFANA_PASSWORD=admin

# AWS (optional - set if using Crossplane/Terraform)
# AWS_ACCESS_KEY_ID=your_key_here
# AWS_SECRET_ACCESS_KEY=your_secret_here
# AWS_REGION=us-east-1

# GitHub (optional - set if using GitHub integration)
# GITHUB_TOKEN=your_token_here
EOF
    echo "✅ .env file created"
else
    echo "ℹ️  .env file already exists"
fi

# Determine docker compose command
if docker compose version &> /dev/null; then
    DOCKER_COMPOSE="docker compose"
else
    DOCKER_COMPOSE="docker-compose"
fi

# Pull Docker images
echo "📥 Pulling Docker images..."
$DOCKER_COMPOSE pull

# Build services
echo "🔨 Building services..."
$DOCKER_COMPOSE build

# Start services
echo "🚀 Starting services..."
$DOCKER_COMPOSE up -d

# Wait for services to be ready
echo "⏳ Waiting for services to start..."
sleep 15

# Check service health
echo "🏥 Checking service health..."
services=("backstage:3000" "argocd-server:8081" "prometheus:9090" "grafana:3001")

for service in "${services[@]}"; do
    IFS=':' read -r name port <<< "$service"
    if curl -f -s "http://localhost:$port" > /dev/null 2>&1; then
        echo "✅ $name is running"
    else
        echo "⚠️  $name is starting (may take a few more seconds)"
    fi
done

echo ""
echo "✨ Setup complete!"
echo ""
echo "📊 Service URLs:"
echo "   - Backstage:  http://localhost:3000"
echo "   - ArgoCD:     http://localhost:8081 (admin/admin123)"
echo "   - Prometheus: http://localhost:9090"
echo "   - Grafana:    http://localhost:3001 (admin/admin)"
echo ""
echo "📝 Next steps:"
echo "   1. Access Backstage at http://localhost:3000"
echo "   2. Configure integrations in backstage/app-config.yaml"
echo "   3. Set up your first application in ArgoCD"
echo ""
echo "💡 Useful commands:"
echo "   - View logs:    docker-compose logs -f"
echo "   - Stop services: docker-compose down"
echo "   - Restart:      docker-compose restart"
echo ""

