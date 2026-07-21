# --- Terraform version and provider requirements ---
terraform {
  required_version = ">= 1.5"
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.0"
    }
  }
}

# --- Provider configuration ---
provider "azurerm" {
  features {}
  resource_provider_registrations = "none"
  # Subscription auto-detected from $ARM_SUBSCRIPTION_ID environment variable
}

# --- Our first resource: a Resource Group ---
resource "azurerm_resource_group" "lab" {
  name     = "rg-terraform-day01"
  location = "centralindia"

  tags = {
    purpose = "learning"
    day     = "01"
    owner   = "dinesh"
  }
}

# --- Outputs ---
output "resource_group_name" {
  value = azurerm_resource_group.lab.name
}

output "resource_group_id" {
  value = azurerm_resource_group.lab.id
}

output "resource_group_location" {
  value = azurerm_resource_group.lab.location
}
