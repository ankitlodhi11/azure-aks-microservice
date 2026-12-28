resource "azurerm_virtual_network" "ask-vnet" {
    for_each = var.vnets
    name                = each.value.name
    address_space       = each.value.address_space
    location            = each.value.location
    resource_group_name = each.value.resource_group_name
  
}

resource "azurerm_subnet" "aks-subnet" {
    for_each = var.subnets
    name                 = each.value.name
    resource_group_name  = each.value.resource_group_name
    virtual_network_name = each.value.virtual_network_name
    address_prefixes     = [each.value.address_prefix]  
     depends_on           = [azurerm_virtual_network.ask-vnet]
}
