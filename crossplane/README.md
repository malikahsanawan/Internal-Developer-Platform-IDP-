# Crossplane Configuration

This directory contains Crossplane configurations for infrastructure management.

## Setup

1. Install Crossplane provider:
```bash
kubectl apply -f config/provider-aws.yaml
```

2. Configure provider credentials:
```bash
kubectl apply -f config/provider-config.yaml
```

3. Apply compositions:
```bash
kubectl apply -f config/composition-example.yaml
```

## Usage

Create infrastructure resources using Crossplane XRDs (Composite Resources).

