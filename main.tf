terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.0"
    }
  }
}

provider "azurerm" {
  resource_provider_registrations = "none"
  features {}
}

resource "azurerm_resource_group" "rg" {
  name     = var.resource_group_name
  location = var.location
}

##########    NETWORK - VNETS & SUBNETS    ############

resource "azurerm_virtual_network" "vnet_1" {
  name                = var.vnet_1_name
  resource_group_name = azurerm_resource_group.rg.name
  location            = var.location
  address_space       = var.address_space
}

resource "azurerm_virtual_network" "vnet_2" {
  name                = var.vnet_2_name
  resource_group_name = azurerm_resource_group.rg.name
  location            = var.location
  address_space       = var.vnet_2_address_space
}

resource "azurerm_virtual_network" "vnet_3" {
  name                = var.vnet_3_name
  resource_group_name = azurerm_resource_group.rg.name
  location            = var.location
  address_space       = var.vnet_3_address_space
}

resource "azurerm_virtual_network" "vnet_4" {
  name                = var.vnet_4_name
  resource_group_name = azurerm_resource_group.rg.name
  location            = var.location
  address_space       = var.vnet_4_address_space
}

resource "azurerm_subnet" "subnet_1" {
  name                 = var.subnet_1_name
  resource_group_name  = azurerm_resource_group.rg.name
  virtual_network_name = azurerm_virtual_network.vnet_1.name
  address_prefixes     = var.subnet_1_address_prefixes
}

resource "azurerm_subnet" "subnet_2" {
  name                 = var.subnet_2_name
  resource_group_name  = azurerm_resource_group.rg.name
  virtual_network_name = azurerm_virtual_network.vnet_2.name
  address_prefixes     = var.subnet_2_address_prefixes
}

resource "azurerm_subnet" "subnet_3" {
  name                 = var.subnet_3_name
  resource_group_name  = azurerm_resource_group.rg.name
  virtual_network_name = azurerm_virtual_network.vnet_3.name
  address_prefixes     = var.subnet_3_address_prefixes
}

resource "azurerm_subnet" "subnet_4" {
  name                 = var.subnet_4_name
  resource_group_name  = azurerm_resource_group.rg.name
  virtual_network_name = azurerm_virtual_network.vnet_4.name
  address_prefixes     = var.subnet_4_address_prefixes
}

##########    COMMON NSG    ############

resource "azurerm_network_security_group" "common_nsg" {
  name                = "common-nsg"
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name

  security_rule {
    name                       = "Allow-SSH-VNet"
    priority                   = 100
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "22"
    source_address_prefix      = "VirtualNetwork"
    destination_address_prefix = "*"
  }
}

##################     NICs      ###################

resource "azurerm_network_interface" "vm_1_nic" {
  name                = "${var.vm_name_1}-nic"
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name

  ip_forwarding_enabled = true

  ip_configuration {
    name                          = "internal"
    subnet_id                     = azurerm_subnet.subnet_1.id
    private_ip_address_allocation = "Dynamic"
  }
}

resource "azurerm_network_interface" "vm_2_nic" {
  name                = "${var.vm_name_2}-nic"
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name

  ip_forwarding_enabled = true

  ip_configuration {
    name                          = "internal"
    subnet_id                     = azurerm_subnet.subnet_2.id
    private_ip_address_allocation = "Dynamic"
  }
}

resource "azurerm_network_interface" "vm_3_nic" {
  name                = "${var.vm_name_3}-nic"
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name

  ip_forwarding_enabled = true

  ip_configuration {
    name                          = "internal"
    subnet_id                     = azurerm_subnet.subnet_3.id
    private_ip_address_allocation = "Dynamic"
  }
}

resource "azurerm_network_interface" "vm_4_nic" {
  name                = "${var.vm_name_4}-nic"
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name

  ip_forwarding_enabled = true

  ip_configuration {
    name                          = "internal"
    subnet_id                     = azurerm_subnet.subnet_4.id
    private_ip_address_allocation = "Dynamic"
  }
}

resource "azurerm_network_interface_security_group_association" "vm_1_nic_assoc" {
  network_interface_id      = azurerm_network_interface.vm_1_nic.id
  network_security_group_id = azurerm_network_security_group.common_nsg.id
}

resource "azurerm_network_interface_security_group_association" "vm_2_nic_assoc" {
  network_interface_id      = azurerm_network_interface.vm_2_nic.id
  network_security_group_id = azurerm_network_security_group.common_nsg.id
}

resource "azurerm_network_interface_security_group_association" "vm_3_nic_assoc" {
  network_interface_id      = azurerm_network_interface.vm_3_nic.id
  network_security_group_id = azurerm_network_security_group.common_nsg.id
}

resource "azurerm_network_interface_security_group_association" "vm_4_nic_assoc" {
  network_interface_id      = azurerm_network_interface.vm_4_nic.id
  network_security_group_id = azurerm_network_security_group.common_nsg.id
}

###################   VMs  ###################

resource "azurerm_linux_virtual_machine" "vm_1" {
  name                = var.vm_name_1
  resource_group_name = azurerm_resource_group.rg.name
  location            = azurerm_resource_group.rg.location
  size                = var.vm_size
  admin_username      = var.admin_username
  admin_password      = var.admin_password
  zone                = var.availability_zone

  network_interface_ids = [
    azurerm_network_interface.vm_1_nic.id,
  ]

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
    disk_size_gb         = var.os_disk_size_gb
  }

  source_image_reference {
    publisher = var.image_publisher
    offer     = var.image_offer
    sku       = var.image_sku
    version   = var.image_version
  }

  disable_password_authentication = false
}

resource "azurerm_linux_virtual_machine" "vm_2" {
  name                = var.vm_name_2
  resource_group_name = azurerm_resource_group.rg.name
  location            = azurerm_resource_group.rg.location
  size                = var.vm_size
  admin_username      = var.admin_username
  admin_password      = var.admin_password
  zone                = var.availability_zone

  network_interface_ids = [
    azurerm_network_interface.vm_2_nic.id,
  ]

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
    disk_size_gb         = var.os_disk_size_gb
  }

  source_image_reference {
    publisher = var.image_publisher
    offer     = var.image_offer
    sku       = var.image_sku
    version   = var.image_version
  }

  disable_password_authentication = false
}

# VM 3 is configured for firewall routing
resource "azurerm_linux_virtual_machine" "vm_3" {
  name                = var.vm_name_3
  resource_group_name = azurerm_resource_group.rg.name
  location            = azurerm_resource_group.rg.location
  size                = var.vm_size
  admin_username      = var.admin_username
  admin_password      = var.admin_password
  zone                = var.availability_zone

  network_interface_ids = [
    azurerm_network_interface.vm_3_nic.id,
  ]

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
    disk_size_gb         = var.os_disk_size_gb
  }

  source_image_reference {
    publisher = var.image_publisher
    offer     = var.image_offer
    sku       = var.image_sku
    version   = var.image_version
  }

  disable_password_authentication = false
}

resource "azurerm_linux_virtual_machine" "vm_4" {
  name                = var.vm_name_4
  resource_group_name = azurerm_resource_group.rg.name
  location            = azurerm_resource_group.rg.location
  size                = var.vm_size
  admin_username      = var.admin_username
  admin_password      = var.admin_password
  zone                = var.availability_zone

  network_interface_ids = [
    azurerm_network_interface.vm_4_nic.id,
  ]

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
    disk_size_gb         = var.os_disk_size_gb
  }

  source_image_reference {
    publisher = var.image_publisher
    offer     = var.image_offer
    sku       = var.image_sku
    version   = var.image_version
  }

  disable_password_authentication = false
}
