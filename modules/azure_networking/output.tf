output "vnet_ids" {
  description = "Map of virtual network keys to their resource IDs"
  value       = { for k, v in azurerm_virtual_network.ask-vnet : k => v.id }
}

output "subnet_ids" {
  description = "Map of subnet keys to their resource IDs"
  value       = { for k, s in azurerm_subnet.aks-subnet : k => s.id }
}
