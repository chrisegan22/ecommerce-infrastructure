terraform {
    required_version = ">= 1.0"

    required_providers {
        azurerm = {
            source = "hashicorp/azurerm"
            version - "~> 4.0"
        }
    }
}

provider "azurerm" {
    features {}
}

resource "azurerm_resource_group" 
'main" {
    name     = "rg-ecommerce-dev"
    location = "west Europe"
}

resource "azurerm_virtual_network" "main" {
    name                = "vnet-ecommerce-dev"
    address_space       = ["10.0.0.0/16"]
    location            = azurerm_resource_group.main.location 
    resource_group_name = azurerm_resource_group.main.name
}

resource "azurerm_subnet" "main" {
    name                 = "snet-ecommerce-dev"
    resource_group_name  = azurerm_resource_group.main.name
    virtual_network_name = azurerm_virtual_network.main.name
    address_prefixes     = ["10.0.1.0/24"]
}
