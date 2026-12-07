terraform {
  required_version = ">= 1.10"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }

  # Partial backend config: the bucket name (which contains the account ID) lives in
  # backend.hcl, which is git-ignored. Copy backend.hcl.example to backend.hcl, fill it in,
  # then run: terraform init -backend-config=backend.hcl
  backend "s3" {
    key          = "dev/platform.tfstate"
    region       = "ap-south-1"
    encrypt      = true
    use_lockfile = true
  }
}

provider "aws" {
  region = var.region

  default_tags {
    tags = {
      Project     = "pci-payments-platform"
      Environment = "dev"
      ManagedBy   = "terraform"
      DataClass   = "pci-demo-no-real-card-data"
    }
  }
}

variable "region" {
  description = "ap-south-1 for the build; me-central-1 (UAE) is the target for data residency"
  type        = string
  default     = "ap-south-1"
}

module "network" {
  source = "../../modules/network"

  name               = "pci-dev"
  vpc_cidr           = "10.20.0.0/16"
  az_count           = 3
  enable_nat_gateway = false # turn on in the EKS step
}

output "vpc_id" {
  value = module.network.vpc_id
}

output "private_subnet_ids" {
  value = module.network.private_subnet_ids
}

output "data_subnet_ids" {
  value = module.network.data_subnet_ids
}
