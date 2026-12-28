data_rg = {
  rg1 = {
    name     = "aks-prod-rg"
    location = "Central India"
  }
}

data_vnets = {
  vnet1 = {
    name                = "aks-prod-vnet"
    address_space       = ["10.2.0.0/16"]
    location            = "Central India"
    resource_group_name = "aks-prod-rg"
  }
}