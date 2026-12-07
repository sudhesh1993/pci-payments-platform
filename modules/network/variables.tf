variable "name" {
  description = "Prefix for resource names, e.g. pci-dev"
  type        = string
}

variable "vpc_cidr" {
  description = "VPC address range"
  type        = string
  default     = "10.20.0.0/16"
}

variable "az_count" {
  description = "How many Availability Zones to spread subnets across"
  type        = number
  default     = 3
}

variable "enable_nat_gateway" {
  description = "NAT gateways cost money every hour. Keep false until EKS nodes need outbound internet."
  type        = bool
  default     = false
}

variable "single_nat_gateway" {
  description = "One shared NAT (cheap, dev) instead of one per AZ (resilient, prod)"
  type        = bool
  default     = true
}

variable "flow_log_retention_days" {
  description = "PCI DSS Req. 10.5.1 asks for at least 12 months of audit log history"
  type        = number
  default     = 365
}
