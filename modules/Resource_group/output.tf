output "rg_names" {
  description = "Map of resource group keys to names"
  value       = { for k, rg in azurerm_resource_group.aks_rg : k => rg.name }
}

output "rg_ids" {
  description = "Map of resource group keys to resource IDs"
  value       = { for k, rg in azurerm_resource_group.aks_rg : k => rg.id }
}
