variable "region" {
  type        = string
  default     = "eu-north-1"
  description = "The region where the resources will be created"
}

# tflint-ignore: terraform_unused_declarations
variable "project_name" {
  description = "Prefix and name"
  type        = string
  default     = "the-great-books"
}

variable "profile" {
  description = "AWS profile"
  type        = string
  default     = "Bohdan"
}