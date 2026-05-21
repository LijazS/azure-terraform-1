variable "resource_group_name" {
  description = "Name of the Azure Resource Group"
  type        = string
}

variable "location" {
  description = "Azure region for resources"
  type        = string
}


variable "vnet_1_name" {
  description = "Name of the first Virtual Network"
  type        = string
}

variable "vnet_2_name" {
  description = "Name of the second Virtual Network"
  type        = string
}

variable "vnet_3_name" {
  description = "Name of the third Virtual Network"
  type        = string
}

variable "vnet_4_name" {
  description = "Name of the fourth Virtual Network"
  type        = string
}

variable "address_space" {
  description = "Address space for the first Virtual Network"
  type        = list(string)
}

variable "vnet_2_address_space" {
  description = "Address space for the second Virtual Network"
  type        = list(string)
}

variable "vnet_3_address_space" {
  description = "Address space for the third Virtual Network"
  type        = list(string)
}

variable "vnet_4_address_space" {
  description = "Address space for the fourth Virtual Network"
  type        = list(string)
}

variable "subnet_1_name" {
  description = "Name of the first subnet"
  type        = string
}

variable "subnet_2_name" {
  description = "Name of the second subnet"
  type        = string
}

variable "subnet_3_name" {
  description = "Name of the third subnet"
  type        = string
}

variable "subnet_4_name" {
  description = "Name of the fourth subnet"
  type        = string
}

variable "subnet_1_address_prefixes" {
  description = "Address prefixes for the first subnet"
  type        = list(string)
}

variable "subnet_2_address_prefixes" {
  description = "Address prefixes for the second subnet"
  type        = list(string)
}

variable "subnet_3_address_prefixes" {
  description = "Address prefixes for the third subnet"
  type        = list(string)
}

variable "subnet_4_address_prefixes" {
  description = "Address prefixes for the fourth subnet"
  type        = list(string)
}

variable "vm_name_1" {
  description = "Name of the first VM"
  type        = string
}

variable "vm_name_2" {
  description = "Name of the second VM"
  type        = string
}

variable "vm_name_3" {
  description = "Name of the third VM"
  type        = string
}

variable "vm_name_4" {
  description = "Name of the fourth VM"
  type        = string
}

variable "vm_size" {
  description = "Size of the Virtual Machine"
  type        = string
}

variable "admin_username" {
  description = "Admin username for the VM"
  type        = string
}

variable "admin_password" {
  description = "Admin password for the VM"
  type        = string
  sensitive   = true
}

variable "os_disk_size_gb" {
  description = "OS disk size in GB"
  type        = number
}

variable "availability_zone" {
  description = "Availability zone for the VM (1, 2, or 3)"
  type        = string
}

variable "image_publisher" {
  description = "Marketplace image publisher"
  type        = string
}

variable "image_offer" {
  description = "Marketplace image offer"
  type        = string
}

variable "image_sku" {
  description = "Marketplace image SKU"
  type        = string
}

variable "image_version" {
  description = "Marketplace image version"
  type        = string
}
