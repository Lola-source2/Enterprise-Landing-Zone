
output "spoke_finance_vnet_id" {
  value = azurerm_virtual_network.vnet_spoke_finance.id
}

output "subnet_spoke_finance_id" {
  value = azurerm_subnet.subnet_spoke_finance.id
}

output "resource_group_spoke_finance_id" {
  value = azurerm_resource_group.rg_spoke_finance.id
}

