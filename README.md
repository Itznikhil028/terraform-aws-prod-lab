# Terraform AWS Production Lab

[![Terraform CI](https://github.com/Itznikhil028/terraform-aws-prod-lab/actions/workflows/terraform-ci.yml/badge.svg)](https://github.com/Itznikhil028/terraform-aws-prod-lab/actions/workflows/terraform-ci.yml)

A hardened, modular Terraform infrastructure lab built locally against **LocalStack** with automated formatting, linting, validation, and **Trivy** IaC security scanning via GitHub Actions.

## Architecture Overview

- **`bootstrap/`**: Provisions the remote state S3 bucket (`cloudsec-tf-state-local`) with versioning, public access block, customer-managed KMS encryption, and DynamoDB locking table (`cloudsec-tf-locks`).
- **`modules/web-server/`**: Reusable EC2 + Security Group module hardened to pass Trivy `HIGH`/`CRITICAL` checks:
  - Encrypted root EBS volume (`encrypted = true`)
  - IMDSv2 enforced (`http_tokens = "required"`)
  - Restricted Security Group egress (HTTPS `443` within VPC CIDR `10.0.0.0/16`)
- **`app/`**: Consumes `modules/web-server` using partial backend configurations to isolate remote state per environment (`env/dev/terraform.tfstate` and `env/staging/terraform.tfstate`).

## CI/CD Security & Quality Gates

Every push and pull request to `main` runs through `.github/workflows/terraform-ci.yml`:
1. **`terraform fmt -check -recursive`** — Enforces consistent HCL formatting.
2. **`terraform validate`** — Validates both `bootstrap` and `app` stacks.
3. **`tflint --recursive`** — Catches provider-specific and best-practice issues.
4. **Trivy IaC Scan** — Fails the build (`exit-code: 1`) on any `HIGH` or `CRITICAL` misconfiguration.

## Quick Start (LocalStack)

Run these commands to bootstrap the remote state and plan the staging environment:

    cd bootstrap
    terraform init
    terraform apply -auto-approve

    cd ../app
    terraform init -reconfigure -backend-config=environments/staging.backend.hcl
    terraform plan -var-file=environments/staging.tfvars.example
