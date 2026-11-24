terraform {
    backend "azurerm" {
    resource_group_name  = "ajayrgstate"
    storage_account_name = "ajaytfstatestorage"
    container_name       = "tfstate"
    key                  = "terraform.tfstate"
  }
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "5.14.0"
    }
  }
}

provider "azurerm" {
  # Configuration options
  features {
    
  }
}

resource "azurerm_resource_group" "example" {
  name     = "ajayrgstate"
  location = "centralindia"
}

resource "azurerm_storage_account" "example" {
  name                     = "ajaytfstatestorage"
  resource_group_name      = azurerm_resource_group.example.name
  location                 = azurerm_resource_group.example.location
  account_tier             = "Standard"
  account_replication_type = "LRS"
}

resource "azurerm_storage_container" "example" {
  name                  = "tfstate"
  storage_account_id    = azurerm_storage_account.example.id
  container_access_type = "private"
}

