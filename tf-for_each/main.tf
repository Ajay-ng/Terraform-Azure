terraform {
 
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
variable "count_var" {
  description = "How many containers"
}

variable "count_names" {
  type = list(string)
  default = [ "Backup","archive","files","myapp" ]
}

resource "azurerm_resource_group" "example" {
  name     = "ajayrgcount"
  location = "centralindia"
}

resource "azurerm_storage_account" "example" {
  name                     = "ajaytfcountstorage123"
  resource_group_name      = azurerm_resource_group.example.name
  location                 = azurerm_resource_group.example.location
  account_tier             = "Standard"
  account_replication_type = "LRS"
}

resource "azurerm_storage_container" "example" {
  name                  = "cont-${var.count_names[count.index]}"
  storage_account_id    = azurerm_storage_account.example.id
  container_access_type = "private"
  count = length(var.count_names)
}

