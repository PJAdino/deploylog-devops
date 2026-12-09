
terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.0"
    }
  }
}

provider "azurerm" {
  features {}

  subscription_id = "2454ab8b-441e-4c27-b967-8d233ba89997"
}

data "azurerm_resource_group" "assessment" {
  name = "rg-deploylog-assessment"
}

resource "azurerm_virtual_network" "main" {
  name                = "vnet-deploylog-iac"
  address_space       = ["10.20.0.0/16"]
  location            = local.location
  resource_group_name = data.azurerm_resource_group.assessment.name
}

resource "azurerm_subnet" "main" {
  name                 = "subnet-deploylog-iac"
  resource_group_name  = data.azurerm_resource_group.assessment.name
  virtual_network_name = azurerm_virtual_network.main.name
  address_prefixes     = ["10.20.1.0/24"]
}

resource "azurerm_network_security_group" "main" {
  name                = "nsg-deploylog-iac"
  location            = local.location
  resource_group_name = data.azurerm_resource_group.assessment.name

  security_rule {
    name                       = "Allow-SSH"
    priority                   = 1001
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "22"
    source_address_prefix      = "197.232.20.48/32"
    destination_address_prefix = "*"
  }

  security_rule {
    name                       = "Allow-HTTP"
    priority                   = 1002
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "80"
    source_address_prefix      = "*"
    destination_address_prefix = "*"
  }

  security_rule {
    name                       = "Allow-HTTPS"
    priority                   = 1003
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "443"
    source_address_prefix      = "*"
    destination_address_prefix = "*"
  }
}
resource "azurerm_public_ip" "main" {
  name                = "pip-deploylog-iac"
  resource_group_name = data.azurerm_resource_group.assessment.name
  location            = local.location
  allocation_method   = "Static"
  sku                 = "Standard"
  domain_name_label   = "deploylog-iac"
}

resource "azurerm_network_interface" "main" {
  name                = "nic-deploylog-iac"
  location            = local.location
  resource_group_name = data.azurerm_resource_group.assessment.name

  ip_configuration {
    name                          = "internal"
    subnet_id                     = azurerm_subnet.main.id
    private_ip_address_allocation = "Dynamic"
    public_ip_address_id          = azurerm_public_ip.main.id
  }
}

locals {
  location = "southafricanorth"
}

resource "azurerm_linux_virtual_machine" "main" {
  name                = "deploylog-iac-vm"
  computer_name       = "deploylog-iac"
  resource_group_name = data.azurerm_resource_group.assessment.name
  location            = local.location
  size                = "Standard_B2als_v2"

  identity {
    type = "SystemAssigned"
  }

  admin_username                  = "azureuser"
  disable_password_authentication = true

  network_interface_ids = [
    azurerm_network_interface.main.id
  ]

  admin_ssh_key {
    username   = "azureuser"
    public_key = file("/home/paul_adino/.ssh/id_ed25519.pub")
  }

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = "Canonical"
    offer     = "ubuntu-24_04-lts"
    sku       = "cvm"
    version   = "24.04.202509140"
  }
}

resource "azurerm_network_interface_security_group_association" "main" {
  network_interface_id      = azurerm_network_interface.main.id
  network_security_group_id = azurerm_network_security_group.main.id
}
