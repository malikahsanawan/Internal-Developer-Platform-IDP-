# Terraform Modules

This directory contains reusable Terraform modules for infrastructure provisioning.

## Modules

### EKS Module
Creates an Amazon EKS cluster with node groups.

### S3 Module
Creates an S3 bucket with best practices (versioning, encryption, public access blocking).

## Usage

```bash
cd examples/eks-example
terraform init
terraform plan
terraform apply
```

## Requirements

- Terraform >= 1.0
- AWS Provider >= 5.0
- AWS credentials configured

