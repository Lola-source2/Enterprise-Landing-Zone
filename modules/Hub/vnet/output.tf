# Output Virtual Network ID

output "vnet_id" {
  value = azurerm_virtual_network.vnet.id
}

# Output Virtual Network Name

output "vnet_name" {
  value = azurerm_virtual_network.vnet.name
}

# Output Subnet for Azure VPN Gateway ID

output "GatewaySubnet_id" {
  value = azurerm_subnet.GatewaySubnet.id
}

# Output Subnet for Azure Firewall ID

output "AzureFirewallSubnet_id" {
  value = azurerm_subnet.AzureFirewallSubnet.id
}

# Output Subnet for Azure Bastion ID
output "AzureBastionSubnet_id" {
  value = azurerm_subnet.AzureBastionSubnet.id
}

output "resource_group_name" {
  value = data.azurerm_resource_group.rg_hub_spoke.name
}

