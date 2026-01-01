.PHONY: help start stop restart logs status clean test build

help: ## Show this help message
	@echo 'Usage: make [target]'
	@echo ''
	@echo 'Available targets:'
	@awk 'BEGIN {FS = ":.*?## "} /^[a-zA-Z_-]+:.*?## / {printf "  %-15s %s\n", $$1, $$2}' $(MAKEFILE_LIST)

DOCKER_COMPOSE := $(shell docker compose version >/dev/null 2>&1 && echo "docker compose" || echo "docker-compose")

start: ## Start all services
	$(DOCKER_COMPOSE) up -d
	@echo "Waiting for services to be ready..."
	@sleep 10
	@echo "Services started! Access Backstage at http://localhost:3000"

stop: ## Stop all services
	$(DOCKER_COMPOSE) down

restart: ## Restart all services
	$(DOCKER_COMPOSE) restart

logs: ## View logs from all services
	$(DOCKER_COMPOSE) logs -f

status: ## Show status of all services
	$(DOCKER_COMPOSE) ps

clean: ## Remove all containers and volumes
	$(DOCKER_COMPOSE) down -v
	docker system prune -f

build: ## Build all services
	$(DOCKER_COMPOSE) build

test: ## Run tests
	@echo "Testing services..."
	@curl -f http://localhost:3000 > /dev/null 2>&1 && echo "✓ Backstage is running" || echo "✗ Backstage is not responding"
	@curl -f http://localhost:8081 > /dev/null 2>&1 && echo "✓ ArgoCD is running" || echo "✗ ArgoCD is not responding"
	@curl -f http://localhost:9090 > /dev/null 2>&1 && echo "✓ Prometheus is running" || echo "✗ Prometheus is not responding"
	@curl -f http://localhost:3001 > /dev/null 2>&1 && echo "✓ Grafana is running" || echo "✗ Grafana is not responding"

setup: ## Initial setup
	@echo "Setting up IDP..."
	@if [ ! -f .env ]; then \
		echo "Creating .env file..."; \
		cp .env.example .env 2>/dev/null || echo "POSTGRES_HOST=postgres\nPOSTGRES_USER=backstage\nPOSTGRES_PASSWORD=backstage" > .env; \
	fi
	@echo "Setup complete!"

backstage-dev: ## Start Backstage in development mode
	cd backstage && yarn install && yarn dev

terraform-init: ## Initialize Terraform
	cd terraform/examples/eks-example && terraform init

terraform-plan: ## Plan Terraform changes
	cd terraform/examples/eks-example && terraform plan

terraform-apply: ## Apply Terraform changes
	cd terraform/examples/eks-example && terraform apply

