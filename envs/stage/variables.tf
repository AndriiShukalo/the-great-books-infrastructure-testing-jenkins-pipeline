variable "region" {
  type        = string
  default     = "eu-north-1"
  description = "The region where the resources will be deployed"
}

variable "project_name" {
  description = "Prefix and name"
  type        = string
  default     = "the-great-books"
}

variable "environment" {
  description = "Environment name"
  type        = string
  default     = "dev"
}

variable "vpc_cidr" {
  description = "CIDR block for the VPC"
  type        = string
  default     = "10.0.0.0/16"
}


variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}
