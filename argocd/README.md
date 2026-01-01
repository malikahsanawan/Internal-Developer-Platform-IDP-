# ArgoCD Configuration

This directory contains ArgoCD application definitions for GitOps deployments.

## Setup

1. Access ArgoCD UI:
   - URL: http://localhost:8081
   - Default username: admin
   - Get initial password: `kubectl -n argocd get secret argocd-initial-admin-secret -o jsonpath="{.data.password}" | base64 -d`

2. Apply applications:
```bash
kubectl apply -f config/application-example.yaml
```

## Usage

ArgoCD will automatically sync applications based on Git repository changes.

