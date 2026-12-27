# terraform-github-actions-ec2

Creates and destroys an AWS EC2 instance (Amazon Linux 2023) with Terraform, run by GitHub Actions. The Terraform state is stored encrypted in S3.

## How it works

- **Apply:** every push to `main` that changes `terraform/` runs init, validate, plan and apply.
- **Destroy:** started by hand from the Actions tab.

## Setup

1. Create an S3 bucket and set its name in `terraform/versions.tf`.
2. Add these repository secrets: `AWS_ACCESS_KEY_ID`, `AWS_SECRET_ACCESS_KEY`, `AWS_SESSION_TOKEN`, `AWS_REGION`.
3. Push a change in `terraform/`.

## Limits

This is a learning project. SSH is open to the internet and apply runs without approval, so don't use it as is in production.
