output "resource_group_name" {
  value       = azurerm_resource_group.main.name
  description = "Name of the created resource group"
}

output "storage_account_name" {
  value       = azurerm_storage_account.data.name
  description = "Name of the created storage account (globally unique)"
}

output "storage_account_id" {
  value       = azurerm_storage_account.data.id
  description = "Full Azure resource ID of the storage account"
}

output "logs_container_url" {
  value       = "${azurerm_storage_account.data.primary_blob_endpoint}${azurerm_storage_container.logs.name}"
  description = "HTTPS URL to the logs container"
}
