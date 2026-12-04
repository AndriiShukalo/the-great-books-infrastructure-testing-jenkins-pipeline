variable "region" {
  type        = string
  default     = "eu-north-1"
  description = "AWS region"
}

variable "bucket_name" {
  type        = string
  default     = "the-great-books-terraform-state"
  description = "S3 bucket name for Terraform state"
}
