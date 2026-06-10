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