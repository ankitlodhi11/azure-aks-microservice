output "acr_ids" {
  description = "Map of ACR keys to their resource IDs"
  value       = { for k, r in azurerm_container_registry.acr : k => r.id }
}

output "acr_login_servers" {
  description = "Map of ACR keys to their login servers"
  value       = { for k, r in azurerm_container_registry.acr : k => r.login_server }
}
