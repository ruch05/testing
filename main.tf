terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
    random = {
      source  = "hashicorp/random"
      version = "~> 3.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

resource "random_id" "bucket_suffix" {
  byte_length = 4
}

resource "aws_s3_bucket" "app_bucket" {
  bucket        = "${var.project_name}-${random_id.bucket_suffix.hex}"
  force_destroy = var.force_destroy

  tags = merge(
    var.tags,
    {
      Name = "${var.project_name}-bucket"
    }
  )
}

variable "aws_region" {
  type        = string
  description = "AWS region where resources will be created."
  default     = "us-east-1"
}

variable "project_name" {
  type        = string
  description = "Project prefix used to name AWS resources."
  default     = "terraform-demo"

  validation {
    condition     = can(regex("^[a-z0-9-]+$", var.project_name))
    error_message = "project_name must contain only lowercase letters, numbers, and hyphens."
  }
}

variable "force_destroy" {
  type        = bool
  description = "Allow bucket deletion even if it contains objects."
  default     = false
}

variable "tags" {
  type        = map(string)
  description = "Optional resource tags."
  default     = {}
}

output "bucket_name" {
  description = "Name of the created S3 bucket."
  value       = aws_s3_bucket.app_bucket.bucket
}
