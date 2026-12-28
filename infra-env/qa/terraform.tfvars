data_rg = {
  rg1 = {
    name     = "aks-qa-rg"
    location = "Central India"
  }
}

data_vnets = {
  vnet1 = {
    name                = "aks-qa-vnet"
    address_space       = ["10.1.0.0/16"]
    location            = "Central India"
    resource_group_name = "aks-qa-rg"
  }
}

data_subnets = {
  subnet1 = {
    name                 = "aks-qa-subnet"
    address_prefix       = "10.1.1.0/24"
    resource_group_name  = "aks-qa-rg"
    virtual_network_name = "aks-qa-vnet"
  }
  subnet2 = {
    name                 = "aks-qa-backend-subnet"
    address_prefix       = "10.1.2.0/24"
    resource_group_name  = "aks-qa-rg"
    virtual_network_name = "aks-qa-vnet"
  }
}

data_akscluster = {
  "aks-qa" = {
    name                = "aks-qa-cluster"
    location            = "Central India"
    resource_group_name = "aks-qa-rg"
    dns_prefix          = "aksqa"
    default_node_pool = {
      name       = "systempool"
      node_count = 1
      vm_size    = "Standard_D2s_v3"
      subnet_key = "subnet1"
    }
  }
}

data_acrs = {
  acr1 = {
    name                = "aksqaacr96e1"
    resource_group_name = "aks-qa-rg"
    location            = "Central India"
    sku                 = "Basic"
  }
}

data_storage_accounts = {
  sa1 = {
    name                = "aksqasa96e1"
    resource_group_name = "aks-qa-rg"
    location            = "Central India"
  }
}
