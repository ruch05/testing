# Terraform starter

This repository includes a starter Terraform script (`main.tf`) that creates:

- an AWS provider configuration
- a random suffix
- an S3 bucket named with your project prefix + random suffix

## Prerequisites

- Terraform `>= 1.5.0`
- AWS credentials configured in your environment (for example via `AWS_PROFILE` or environment variables)

## Usage

```bash
terraform init
terraform plan
terraform apply
```

## Customization

Variables available in `main.tf`:

- `aws_region` (default: `us-east-1`)
- `project_name` (default: `terraform-demo`)
- `force_destroy` (default: `false`)
- `tags` (default: `{}`)
