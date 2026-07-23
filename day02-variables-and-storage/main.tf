# --- Locals: computed values used across resources ---
locals {
  name_prefix = "${var.project}-${var.environment}"

  common_tags = {
    project     = var.project
    environment = var.environment
    owner       = var.owner
    managed_by  = "terraform"
    day         = "02"
  }
}

# --- Random suffix for globally-unique storage account name ---
resource "random_string" "storage_suffix" {
  length  = 6
  upper   = false
  special = false
  numeric = true
}

# --- Resource Group ---
resource "azurerm_resource_group" "main" {
  name     = "rg-${local.name_prefix}"
  location = var.location
  tags     = local.common_tags
}

# --- Storage Account ---
resource "azurerm_storage_account" "data" {
  # Storage account names: lowercase, alphanumeric, 3-24 chars, GLOBALLY UNIQUE
  name                     = "st${var.project}${var.environment}${random_string.storage_suffix.result}"
  resource_group_name      = azurerm_resource_group.main.name
  location                 = azurerm_resource_group.main.location
  account_tier             = "Standard"
  account_replication_type = "LRS" # Locally-redundant — cheapest option
  min_tls_version          = "TLS1_2"

  # Security defaults — real orgs enforce these
  allow_nested_items_to_be_public = false

  tags = local.common_tags
}

# --- Blob Container inside the storage account ---
resource "azurerm_storage_container" "logs" {
  name                  = "logs"
  storage_account_id    = azurerm_storage_account.data.id
  container_access_type = "private"
}
