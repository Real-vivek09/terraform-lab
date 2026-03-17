variable "environment_name" {
  description = "The name of the environment (dev, staging, prod)"
  type        = string

  validation {
    condition     = can(regex("^(dev|staging|prod)$", var.environment_name))
    error_message = "Environment must be 'dev', 'staging', or 'prod'."
  }
}

variable "resource_tags" {
  description = "Tags to apply to all resources"
  type        = map(string)

  validation {
    condition     = length(var.resource_tags) >= 2
    error_message = "Must provide at least 2 tags."
  }

  default = {
    Environment = "development"
    ManagedBy   = "Terraform"
  }
}

variable "enable_validation" {
  description = "Enable additional validation checks"
  type        = bool
  default     = true
}
