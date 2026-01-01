#!/bin/bash

set -e

echo "🧪 Testing IDP Platform Setup"
echo "=============================="

# Determine docker compose command
if command -v docker-compose &> /dev/null; then
    DOCKER_COMPOSE="docker-compose"
elif docker compose version &> /dev/null 2>&1; then
    DOCKER_COMPOSE="docker compose"
else
    echo "❌ Docker Compose not found. Please install docker-compose."
    echo "   Install: sudo apt-get install docker-compose"
    exit 1
fi

echo "✅ Using: $DOCKER_COMPOSE"
echo ""

# Test docker-compose config
echo "📋 Validating docker-compose.yml..."
$DOCKER_COMPOSE config > /dev/null 2>&1
if [ $? -eq 0 ]; then
    echo "✅ docker-compose.yml is valid"
else
    echo "❌ docker-compose.yml has errors"
    exit 1
fi

# Check if services are running
echo ""
echo "🔍 Checking running services..."
SERVICES=("idp-backstage:3000" "idp-argocd-server:8081" "idp-prometheus:9090" "idp-grafana:3001" "idp-postgres:5432")

for service in "${SERVICES[@]}"; do
    IFS=':' read -r name port <<< "$service"
    if docker ps --format '{{.Names}}' | grep -q "^${name}$"; then
        if curl -f -s "http://localhost:${port}" > /dev/null 2>&1 || [ "$port" = "5432" ]; then
            echo "✅ $name is running on port $port"
        else
            echo "⚠️  $name is running but not responding on port $port"
        fi
    else
        echo "❌ $name is not running"
    fi
done

echo ""
echo "📊 Container Status:"
$DOCKER_COMPOSE ps

echo ""
echo "✨ Test complete!"

