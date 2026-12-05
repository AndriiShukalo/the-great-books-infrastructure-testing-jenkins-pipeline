variable "region" {
  type        = string
  default     = "eu-north-1"
  description = "The region where the resources will be deployed"
}

variable "environment" {
  description = "Environment name"
  type        = string
  default     = "dev"
}


