output "storage_account_ids" {
  description = "Map of storage account keys to their resource IDs"
  value       = { for k, s in azurerm_storage_account.sa : k => s.id }
}

output "storage_account_names" {
  description = "Map of storage account keys to their names"
  value       = { for k, s in azurerm_storage_account.sa : k => s.name }
}
