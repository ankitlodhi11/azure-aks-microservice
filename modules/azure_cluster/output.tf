output "cluster_ids" {
  description = "Map of AKS cluster keys to their resource IDs"
  value       = { for k, c in azurerm_kubernetes_cluster.aks-infra-cluster : k => c.id }
}

output "cluster_names" {
  description = "Map of AKS cluster keys to their names"
  value       = { for k, c in azurerm_kubernetes_cluster.aks-infra-cluster : k => c.name }
}

output "kubelet_identity_object_ids" {
  description = "Map of AKS cluster keys to kubelet identity object IDs"
  value       = { for k, c in azurerm_kubernetes_cluster.aks-infra-cluster : k => c.kubelet_identity[0].object_id }
}
