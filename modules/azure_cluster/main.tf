# data "azurerm_client_config" "current" {}
resource "azurerm_kubernetes_cluster" "aks-infra-cluster" {
  for_each                          = var.akscluster
  name                              = each.value.name
  location                          = each.value.location
  resource_group_name               = each.value.resource_group_name
  dns_prefix                        = each.value.dns_prefix
  sku_tier                          = each.value.sku_tier
  role_based_access_control_enabled = each.value.role_based_access_control_enabled
  local_account_disabled            = each.value.local_account_disabled

  default_node_pool {
    name            = each.value.default_node_pool.name
    node_count      = each.value.default_node_pool.node_count
    vm_size         = each.value.default_node_pool.vm_size
    vnet_subnet_id  = each.value.default_node_pool.vnet_subnet_id
    os_disk_size_gb = each.value.default_node_pool.os_disk_size_gb
    type            = each.value.default_node_pool.type
  }

  dynamic "azure_active_directory_role_based_access_control" {
    for_each = each.value.tenant_id != null ? [1] : []
    content {
      tenant_id          = each.value.tenant_id
      azure_rbac_enabled = each.value.azure_rbac_enabled
    }
  }

  identity {
    type = "SystemAssigned"
  }

  network_profile {
    network_plugin    = "azure"
    load_balancer_sku = "standard"
    outbound_type     = "loadBalancer"
    service_cidr = "172.20.0.0/16"
    dns_service_ip = "172.20.0.10"
  }
}
