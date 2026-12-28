data_rg = {
  rg1 = {
    name     = "aks-infra-rg"
    location = "Central India"
  }
}

data_vnets = {
  vnet1 = {
    name                = "aks-infra-vnet"
    address_space       = ["10.0.0.0/16"]
    location            = "Central India"
    resource_group_name = "aks-infra-rg"
  }
}

data_subnets = {
  subnet1 = {
    name                 = "aks-infra-subnet"
    address_prefix       = "10.0.1.0/24"
    resource_group_name  = "aks-infra-rg"
    virtual_network_name = "aks-infra-vnet"
  }
  subnet2 = {
    name                 = "aks-backend-subnet"
    address_prefix       = "10.0.2.0/24"
    resource_group_name  = "aks-infra-rg"
    virtual_network_name = "aks-infra-vnet"
  }
}

data_akscluster = {
  "aks-data" = {
    name                = "data-akes"
    location            = "Central India"
    resource_group_name = "aks-infra-rg"
    dns_prefix          = "aksdev"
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
    name                = "aksdevacr96e1"
    resource_group_name = "aks-infra-rg"
    location            = "Central India"
    sku                 = "Basic"
  }
}

data_storage_accounts = {
  sa1 = {
    name                = "aksdevsa96e1"
    resource_group_name = "aks-infra-rg"
    location            = "Central India"
  }
}
