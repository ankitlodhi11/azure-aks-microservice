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

data_subnets = {
  subnet1 = {
    name                 = "aks-prod-subnet"
    address_prefix       = "10.2.1.0/24"
    resource_group_name  = "aks-prod-rg"
    virtual_network_name = "aks-prod-vnet"
  }
  subnet2 = {
    name                 = "aks-prod-backend-subnet"
    address_prefix       = "10.2.2.0/24"
    resource_group_name  = "aks-prod-rg"
    virtual_network_name = "aks-prod-vnet"
  }
}

data_akscluster = {
  "aks-prod" = {
    name                = "aks-prod-cluster"
    location            = "Central India"
    resource_group_name = "aks-prod-rg"
    dns_prefix          = "aksprod"
    sku_tier            = "Standard"
    default_node_pool = {
      name       = "systempool"
      node_count = 2
      vm_size    = "Standard_D2s_v3"
      subnet_key = "subnet1"
    }
  }
}

data_acrs = {
  acr1 = {
    name                = "aksprodacr96e1"
    resource_group_name = "aks-prod-rg"
    location            = "Central India"
    sku                 = "Standard"
  }
}

data_storage_accounts = {
  sa1 = {
    name                     = "aksprodsa96e1"
    resource_group_name      = "aks-prod-rg"
    location                 = "Central India"
    account_replication_type = "GRS"
  }
}
