variable "location" {
  type    = string
  default = "centralindia"
}

variable "project" {
  type    = string
  default = "azday2"
}

variable "environment" {
  type    = string
  default = "dev"
}

variable "owner" {
  type    = string
  default = "dinesh"
}

variable "admin_username" {
  type    = string
  default = "azureuser"
}

variable "allowed_ssh_source_cidr" {
  type        = string
  description = "IP range allowed to SSH in. Set to your public IP + /32 for security."
  default     = "*" # WIDE OPEN for learning. You'll tighten this in Part 6.
}
