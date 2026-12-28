output "subnet_ids" {
  description = "Map of subnet keys to their resource IDs"
  value       = { for k, s in azurerm_subnet.aks-subnet : k => s.id }
}
