terraform {
    required_version = ">= 1.0"

    required_providers {
        azurerm = {
            source = "hashicorp/azurerm"
            version = "~> 4.0"
        }
    }
}

provider "azurerm" {
    features {}
}

resource "azurerm_resource_group" "main" {
    name     = "rg-ecommerce-${var.environment}"
    location = var.location
}

resource "azurerm_virtual_network" "main" {
    name                = "vnet-ecommerce-${var.environment}"
    address_space       = ["10.0.0.0/16"]
    location            = azurerm_resource_group.main.location 
    resource_group_name = azurerm_resource_group.main.name
}

resource "azurerm_subnet" "main" {
    name                 = "snet-ecommerce-${var.environment}"
    resource_group_name  = azurerm_resource_group.main.name
    virtual_network_name = azurerm_virtual_network.main.name
    address_prefixes     = ["10.0.1.0/24"]
}

resource "azurerm_network_security_group" "main" {
    name                = "nsg-ecommerce-${var.environment}"
    location            = azurerm_resource_group.main.location
    resource_group_name = azurerm_resource_group.main.name

    # Security rules to allow HTTP and HTTPS traffic
    security_rule {
        name                       = "Allow-HTTP"
        priority                   = 100
        direction                  = "Inbound"
        access                     = "Allow"
        protocol                   = "Tcp"
        source_port_range          = "*"
        destination_port_range     = "80"
        source_address_prefix      = "*"
        destination_address_prefix = "*"
    }

    # Security rules to allow HTTPS traffic
    security_rule {
        name                       = "Allow-HTTPS"
        priority                   = 110
        direction                  = "Inbound"
        access                     = "Allow"
        protocol                   = "Tcp"
        source_port_range          = "*"
        destination_port_range     = "443"
        source_address_prefix      = "*"
        destination_address_prefix = "*"
    }

        # Security rule to allow SSH
    security_rule {
        name                       = "Allow-SSH"
        priority                   = 120
        direction                  = "Inbound"
        access                     = "Allow"
        protocol                   = "Tcp"
        source_port_range          = "*"
        destination_port_range     = "22"
        source_address_prefix      = "*"
        destination_address_prefix = "*"
    }
}

resource "azurerm_subnet_network_security_group_association" "main" {
    subnet_id                 = azurerm_subnet.main.id
    network_security_group_id = azurerm_network_security_group.main.id
}

resource "azurerm_public_ip" "main" {
    name                = "pip-ecommerce-${var.environment}"
    resource_group_name = azurerm_resource_group.main.name
    location            = azurerm_resource_group.main.location
    allocation_method   = "Dynamic"

    sku = "Standard"
}

resource "azurerm_network_interface" "main" {
    name                = "nic-ecommerce-${var.environment}"
    location            = azurerm_resource_group.main.location
    resource_group_name = azurerm_resource_group.main.name

    ip_configuration {
        name                          = "internal"
        subnet_id                     = azurerm_subnet.main.id
        private_ip_address_allocation = "Dynamic"
        public_ip_address_id          = azurerm_public_ip.main.id
    }
}

resource "azurerm_linux_virtual_machine" "main" {
    name                = "vm-ecommerce-${var.environment}"
    resource_group_name = azurerm_resource_group.main.name
    location            = azurerm_resource_group.main.location
    size                = "Standard_B1s"
    admin_username      = "azureuser"
    network_interface_ids = [
        azurerm_network_interface.main.id,
    ]

    disable_password_authentication = true

    admin_ssh_key {
        username  = "azureuser"
        public_key = var.public_ssh_key
    }

    os_disk {
        caching              = "ReadWrite"
        storage_account_type = "Standard_LRS"
    }

    source_image_reference {
        publisher = "Canonical"
        offer     = "0001-com-ubuntu-server-jammy"
        sku       = "22_04-LTS"
        version   = "latest"
    }
}

resource "azurerm_storage_account" "main" {
    name                     = "stecommerce${var.environment}001"
    resource_group_name      = azurerm_resource_group.main.name
    location                 = azurerm_resource_group.main.location
    account_tier             = "Standard"
    account_replication_type = "LRS"
}

output "resource_group_name" {
    value = azurerm_resource_group.main.name
}
output "virtual_network_name" {
    value = azurerm_virtual_network.main.name
}
output "subnet_name" {
    value = azurerm_subnet.main.name
}
output "network_security_group_name" {
    value = azurerm_network_security_group.main.name
}
output "network_interface_name" {
    value = azurerm_network_interface.main.name
}
output "linux_virtual_machine_name" {
    value = azurerm_linux_virtual_machine.main.name
}
output "storage_account_name" {
    value = azurerm_storage_account.main.name
}