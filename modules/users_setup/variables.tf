variable "users" {
  description = "Map of IAM users to create."
  type = map(object({
    name                 = string
    path                 = optional(string, "/")
    force_destroy        = optional(bool, false)
    permissions_boundary = optional(string, null)
    tags                 = optional(map(string), {})
  }))
  default = {}
}

variable "tags" {
  description = "Common tags applied to all IAM users."
  type        = map(string)
  default     = {}
}

variable "group_name" {
  description = "Name of the IAM group to create and assign users to."
  type        = string
  default     = null
}

# tflint-ignore: terraform_unused_declarations
variable "group_policy_arns" {
  description = "List of IAM policy ARNs to attach to the group."
  type        = list(string)
  default     = []
}
