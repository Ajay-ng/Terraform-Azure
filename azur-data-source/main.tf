terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 5.14"
    }
  }

  required_version = ">= 1.5.0"
}

provider "azurerm" {
  features {}
}

data "azurerm_resource_group" "exsisting-rg" {
    name = "rg-data-source-01"
  
}

resource "azurerm_storage_account" "example" {
  name                     = "ajaytfstatestorage01"
  resource_group_name      = data.azurerm_resource_group.exsisting-rg.name
  location                 = data.azurerm_resource_group.exsisting-rg.location
  account_tier             = "Standard"
  account_replication_type = "LRS"
}