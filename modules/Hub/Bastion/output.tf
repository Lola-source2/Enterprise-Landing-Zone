# Output values for Bastion module

output "public_ip_bastion_id" {
  value = azurerm_public_ip.public_ip_bastion.id
}

output "bastion_id" {
  value = azurerm_bastion_host.AzureBastion.id
}

output "nsg_bastion_id" {
  value = azurerm_network_security_group.nsg_bastion.id
}

output "deny_nsg_internet_id" {
  value = azurerm_network_security_group.deny_nsg_internet.id
}