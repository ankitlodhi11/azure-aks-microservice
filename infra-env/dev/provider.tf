terraform {
  #    version = ">= 1.13.4"
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.7.0"
    }
  }
}
provider "azurerm" {
  features {}
  subscription_id = "96e1ed71-cfa4-4058-8446-0cc8d9e9f204"
}