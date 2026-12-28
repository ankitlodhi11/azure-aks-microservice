terraform {
  backend "azurerm" {
    resource_group_name  = "aks-state-file"
    storage_account_name = "aks123statefile"
    container_name       = "tfstate"
    key                  = "prod.terraform.tfstate"
  }
}
