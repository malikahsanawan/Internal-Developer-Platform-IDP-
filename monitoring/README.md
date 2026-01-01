# Monitoring Setup

This directory contains monitoring configurations for Prometheus and Grafana.

## Components

- **Prometheus**: Metrics collection and alerting
- **Grafana**: Visualization and dashboards

## Access

- Prometheus: http://localhost:9090
- Grafana: http://localhost:3001 (admin/admin)

## Configuration

Prometheus scrape configurations are in `prometheus/prometheus.yml`.
Grafana datasources and dashboards are auto-provisioned from the `grafana/` directory.

