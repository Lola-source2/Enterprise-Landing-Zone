# Output of Public IP for Azure Firewall

output "public_ip_firewall_id" {
  value = azurerm_public_ip.public_ip_firewall.id
}

# Output Of Azure Firewall ID

output "firewall_id" {
  value = azurerm_firewall.firewall.id
}

output "firewall_private_ip_id" {
  value = azurerm_firewall.firewall.ip_configuration[0].subnet_id
}