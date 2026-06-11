variable "aws_region" {
  type        = string
  description = "The AWS Region to deploy the network infrastructure into."
  default     = "us-east-1"
}

variable "vpc_cidr" {
  type        = string
  description = "The CIDR block for the foundational VPC network."
  default     = "10.0.0.0/16"
}

variable "environment" {
  type        = string
  description = "Deployment environment naming convention (e.g., Lab, Dev, Prod)."
  default     = "Lab"
}

# --- New Open-Source Production Extensions ---

variable "availability_zones" {
  type        = list(string)
  description = "A list of Availability Zones in the region for multi-AZ subnet distribution."
  default     = ["us-east-1a", "us-east-1b", "us-east-1c"]
}

variable "public_subnet_cidrs" {
  type        = list(string)
  description = "CIDR blocks for the public subnets (typically hosting NAT gateways/ALBs)."
  default     = ["10.0.1.0/24", "10.0.2.0/24", "10.0.3.0/24"]
}

variable "private_subnet_cidrs" {
  type        = list(string)
  description = "CIDR blocks for the private subnets (typically hosting application servers/compute)."
  default     = ["10.0.11.0/24", "10.0.12.0/24", "10.0.13.0/24"]
}

variable "enable_nat_gateway" {
  type        = bool
  description = "Should be true if you want to provision NAT Gateways for private subnet internet egress."
  default     = true
}

variable "single_nat_gateway" {
  type        = bool
  description = "Should be true if you want to provision a single shared NAT Gateway across all private subnets to save cost in lab environments."
  default     = true
}

variable "tags" {
  type        = map(string)
  description = "A map of tags to assign to all resources for cost tracking and ownership."
  default = {
    Project   = "AWS-Network-Ops"
    ManagedBy = "Terraform"
  }
}