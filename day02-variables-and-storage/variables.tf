variable "environment" {
  type        = string
  description = "Environment name (dev/staging/prod)"
  default     = "dev"

  validation {
    condition     = contains(["dev", "staging", "prod"], var.environment)
    error_message = "environment must be one of: dev, staging, prod."
  }
}

variable "location" {
  type        = string
  description = "Azure region"
  default     = "centralindia"
}
variable "owner" {
  type	      = string
  description = "owner"
  default     = "dinesh15"
}

variable "project" {
  type        = string
  description = "Project name — used as a prefix on all resources"
  default     = "tfday2"
}
