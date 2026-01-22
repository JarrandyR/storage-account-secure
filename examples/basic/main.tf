terraform {
  required_providers {
    azurerm = {
      source = "hashicorp/azurerm"
    }
  }
}

provider "azurerm" {
  features {}


  subscription_id = "dd9cb0e9-ca68-463a-ae70-1f0e29d04b41"

 # Don't try to auto-register everything in the subscription
  resource_provider_registrations = "none"
}


resource "azurerm_resource_group" "rg" {
  name     = "rg-iac-example"
  location = "eastus"
}

module "storage" {
  source              = "../../"
  name                = "stjarra902731" # must be globally unique
  resource_group_name = azurerm_resource_group.rg.name
  location            = azurerm_resource_group.rg.location

  tags = {
    owner = "you"
    env   = "dev"
  }
}

output "storage_name" {
  value = module.storage.name
}
