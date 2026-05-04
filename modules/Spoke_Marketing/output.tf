# Output for Spoke module



output "vnet_spoke_marketing_id" {
  value = azurerm_virtual_network.vnet_spoke_marketing.id
}

output "subnet_spoke_marketing_id" {
  value = azurerm_subnet.subnet_spoke_marketing.id
}

output "resource_group_spoke_marketing_id" {
  value = azurerm_resource_group.rg_spoke_marketing.id
}