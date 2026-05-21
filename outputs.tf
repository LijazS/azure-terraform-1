output "vnet_1_id" {
  description = "ID of the first virtual network"
  value       = azurerm_virtual_network.vnet_1.id
}

output "vnet_2_id" {
  description = "ID of the second virtual network"
  value       = azurerm_virtual_network.vnet_2.id
}

output "vnet_3_id" {
  description = "ID of the third virtual network"
  value       = azurerm_virtual_network.vnet_3.id
}

output "vnet_4_id" {
  description = "ID of the fourth virtual network"
  value       = azurerm_virtual_network.vnet_4.id
}

output "vm_1_private_ip" {
  description = "Private IP address of the first VM"
  value       = azurerm_network_interface.vm_1_nic.private_ip_address
}

output "vm_2_private_ip" {
  description = "Private IP address of the second VM"
  value       = azurerm_network_interface.vm_2_nic.private_ip_address
}

output "vm_3_private_ip" {
  description = "Private IP address of the third VM"
  value       = azurerm_network_interface.vm_3_nic.private_ip_address
}

output "vm_4_private_ip" {
  description = "Private IP address of the fourth VM"
  value       = azurerm_network_interface.vm_4_nic.private_ip_address
}
